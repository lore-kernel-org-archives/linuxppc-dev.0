Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720D5606A321
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 22:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKFYlSBC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqSf10Kzcz3f4Z;
	Thu, 17 Dec 2026 09:05:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797458728;
	cv=none; b=H0YNOA8Dq4OTvsYv6IZGf0tk/oM/imoqLI0MP0TEtSUsAagT2ceVAARUxt0vZjEl6/Cn5pTduRR+OxGXfrcG5P9zxOf52+i23uM7M0w4jjux/JONuBjmHTToymupqFHvQER557ywAE6g5/t28dhcv73Xp0ddmH/hYHIH1nYBLARDix8pVqLY2DJAXi2hqaTIQyfwjJlLrrY9YnV6QzgPIjsg5FQQo5hmE6TcLdaZCd9cm/LyJsuc+A2BW5JxfGOdk507Tm/gzDNwQJ5P/vKgHpEGmIsO8JGR9EXhM/tuq+lnbCOeggRLDgJHMmYmIQb7DvtDXDC0maYDJhdipBRI6g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797458728; c=relaxed/relaxed;
	bh=00g1Gg94t4LYhUN3JAEes16EuUhnZfWCcPFpJbNHfhM=;
	h=Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To; b=kqzg+5wPEZ5mxDGgZdIz5R7tjUi44+o5ZiOeDue3BVF2EtFlNyJdFf58/uk22c9EkPmau0Xv3SX717IBnHUav2hjrYiRQQwxuiemc4iw9d3Y1qWyi00hr1h/asUYW/ke2Wifw9c1H+VjwmImJ2UE32SwLPRH1M39pPy3ciVEdD/2Ll31XatCdnz8x1sCpAkfc1v2meEywRCsuYBTjR4hr7ItAP2HlbNuQMSLenKAIECcQqJ+HhxP3zY+8MXs1lAwDic+9Vv3frIpAtnHyKJNKx6tIxJ7paMCSToR9+AqcWykQ3Cry50LttcAhqlFIkBT4rr8FfI0tTxrlJSwkyS/WQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKFYlSBC; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=helgaas@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKFYlSBC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=helgaas@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqSf01s3Jz3f41
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 09:05:28 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 952BF60154;
	Wed, 16 Dec 2026 22:05:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A5841F00936;
	Wed, 16 Dec 2026 22:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458725;
	bh=00g1Gg94t4LYhUN3JAEes16EuUhnZfWCcPFpJbNHfhM=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=TKFYlSBCaYQGupykS7epWB5gmU8ixHQqp2titFWIJ3G0UwxVkOxnPvo98qOucWKv6
	 2CIfqr/JhwF+PL8GLMLlV0sFTCVxzS8/lscNp+P8FZl8UHJtPfuiUv+cv7+KYNEZF1
	 g/gAHgCQOg57gaW0YWLHP4s01IGovPzJ7Vlgmd8EfGkR63ShZP9J+Oe8BQHA2/gCO3
	 awqnviY6MbRxxuL2MarfedFKf5OzMh7rmvPCT5Eq+5oYdMWt7wgqzX8JkiltkphAiQ
	 4bDJAnJhK0DLgn5h5lCbRxz+DS69s2GjnesgjdnJIpBWQFZmwG+3uk5gsbAet4jJyB
	 WWdeYH9RfpP4g==
Date: Wed, 16 Dec 2026 16:05:23 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org,
	imx@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
	linux-rockchip@lists.infradead.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] PCI: dwc: Check the pme_turn_off callback return value
Message-ID: <20261216220523.GA2712664@bhelgaas>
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
In-Reply-To: <20261111041821.2259326-1-shawn.lin@rock-chips.com>
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 11, 2026 at 12:18:21PM +0800, Shawn Lin wrote:
> dw_pcie_suspend_noirq() invokes the optional host ->pme_turn_off()
> callback but ignores its result, so a platform that fails to send
> PME_Turn_Off still has the link brought down as if the handshake had
> completed.
> 
> Turn the callback into an int returning function and propagate its
> error from dw_pcie_suspend_noirq(), matching how the generic
> dw_pcie_pme_turn_off() path is already handled.
> ...

I think these can be simplified slightly:

> +static int ls_pcie_send_turnoff_msg(struct dw_pcie_rp *pp)
> ...
> -	if (ret)
> +	if (ret) {
>  		dev_err(pcie->pci->dev, "PME_Turn_off timeout\n");
> +		return ret;
> +	}
> +
> +	return 0;
>  }

  if (ret)
    dev_err(pcie->pci->dev, "PME_Turn_off timeout\n");

  return ret;

> +static int rockchip_pcie_pme_turn_off(struct dw_pcie_rp *pp)
>  {
> ...
> -	if (ret)
> +	if (ret) {
>  		dev_err(dev, "Failed to get ready to enter L23 message\n");
> +		ret = 0;
> +	}
> +
> +	return ret;
>  }

  if (ret)
    dev_err(pcie->pci->dev, "PME_Turn_off timeout\n");

  return ret;

