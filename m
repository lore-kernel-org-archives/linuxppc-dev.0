Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13673606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 19:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gclf66jB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k00kZ0lzqz2yTH;
	Thu, 31 Dec 2026 06:39:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798659542;
	cv=none; b=jPzX8Oe5Z+AXZ7m3QTta37ZzB152Xgd+OpRka7WVwXijCXYqOQybfiNBeqz9ZgdztTDEzrTSNJxU0xxgMRN1JdfP6YFJ3VFdkf2hpSEMc0sW/+HgI+TOF10/cj2BdnsnUVxhQLSV/v+q5GsDh/9+g16wMJxS0H8jMyxDC8ITDQ8pZWzkaabGpBJN9DTjTezPw8oZo6V7iuDwuAMjabC1rXQ6ZqG/i985PquIARDyMiFkrxb6Dv7v8/nnPVnIML1Ip8lcE/e0rZfGSUp4S0894qOIE8wF/BwztYbx43jIIE8oNfbNDMWl8Y00hLwjm1tG/sMqNeJzP8LxA0sMtxqFSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798659542; c=relaxed/relaxed;
	bh=hP+XS4I92aKX6h8auxrahO9xjoCn6C69+9eV3kQ4Iqc=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=icx47HELPDZJlFRf2oEIckKZ27oOi2Q5ct5oGLRQwiU70pVxUKmaFWior63irE3IFID9xdOGVypP1hsXFihePsCwb8+7Qq+OdjXfEiaJPcVzuyYi1WAhiBzpqrb+7gkaSvBvTBMjxe6RyYOQo4sJImsgaXS3uyIPRMTU1fr/Q6ckVkJa3TjWiVDsCzhkiekl2rmclqzHJ5BlTJY074BaLEiXfNl/MXjF18heCV0Nh/zOHf5Covf6cpIx69r0XdJXvv0VekmfBFn7AxygmWVjg+SoYc9AF0XHQpsWWuQq1Ss7IPilSMSeMhWwUETJ3KGdHc9jMxRyorinIG7D2jXR7A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gclf66jB; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gclf66jB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4k00kX43YCz2xlj
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 06:39:00 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id D2B1E402BD;
	Wed, 30 Dec 2026 19:38:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 31BBE1F000DA;
	Wed, 30 Dec 2026 19:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659537;
	bh=hP+XS4I92aKX6h8auxrahO9xjoCn6C69+9eV3kQ4Iqc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Gclf66jBOeND1ucMN2E5n20Ie6JhcOxtEjJZnHWwI2THZE4MaQOumCxcy4/1yD2vT
	 gOjANnMxbKuzqaEdrlYvFdGN3tL9G9yE3+y0u30HeHrt2FgkGRadksS5qpF3nf/iAS
	 tYXKL29u/9WZ+mmaURT5XPghsVzB5oxnh9TyDgOkR2qDglpuYlhkovLokAKaBwzH2w
	 sAo0sgV4n5V1jFB0PHInjrhGvoxtD340nOoNUOkmNpiJrRs2YbC+2+3rnOonTt+t8t
	 5x/c92bOVq4VY8B1K0OpUrltl/F+3L3q4o5LqSf+36vcY+PXjru1xzEJzebotix6x1
	 favnLXvr72/rQ==
Date: Wed, 30 Dec 2026 21:38:54 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Ma Ke <make_ruc2021@163.com>
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
	peterhuewe@gmx.de, jgg@ziepe.ca, stefanb@linux.vnet.ibm.com,
	jason.gunthorpe@obsidianresearch.com, linuxppc-dev@lists.ozlabs.org,
	linux-integrity@vger.kernel.org, akpm@linux-foundation.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] tpm: ibmvtpm: Fix IRQ and resource leaks on probe
 failure
Message-ID: <azVdzvKLS4LytogX@kernel.org>
References: <20261230120715.1005297-1-make_ruc2021@163.com>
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
In-Reply-To: <20261230120715.1005297-1-make_ruc2021@163.com>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 08:07:15PM +0800, Ma Ke wrote:
> tpm_ibmvtpm_probe() requests the VIO IRQ and stores ibmvtpm as the
> handler cookie. If probe fails after request_irq(), the error path
> jumps to init_irq_cleanup. This happens in vio_enable_interrupts(),
> the CRQ init/version/RTCE-size commands, or the CRQ response timeout.
> The cleanup frees CRQ memory and kfree()s ibmvtpm. It does not call
> free_irq(). The IRQ handler can then run with a dangling pointer.
> This causes a use-after-free. A failed tpm_chip_register() also
> returns without running any cleanup.
> 
> Route all post-request_irq failures through a new label. This includes
> tpm_chip_register() failure. The new label calls free_irq() before
> releasing the CRQ, DMA mapping, RTCE buffer and ibmvtpm. Keep the
> request_irq() failure path free of free_irq().
> 
> Fixes: afb5abc262e9 ("tpm: two-phase chip management functions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ma Ke <make_ruc2021@163.com>

Much better.

> ---
> Changes in v2:
> - Drop the last sentence as suggested by Jarkko.
> ---
>  drivers/char/tpm/tpm_ibmvtpm.c | 22 +++++++++++++++++-----
>  1 file changed, 17 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmvtpm.c
> index 98e0fea94b59..f0b6d573d5f3 100644
> --- a/drivers/char/tpm/tpm_ibmvtpm.c
> +++ b/drivers/char/tpm/tpm_ibmvtpm.c
> @@ -662,7 +662,7 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
>  	rc = vio_enable_interrupts(vio_dev);
>  	if (rc) {
>  		dev_err(dev, "Error %d enabling interrupts\n", rc);
> -		goto init_irq_cleanup;
> +		goto free_irq_cleanup;
>  	}
>  
>  	init_waitqueue_head(&ibmvtpm->wq);
> @@ -675,15 +675,15 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
>  
>  	rc = ibmvtpm_crq_send_init(ibmvtpm);
>  	if (rc)
> -		goto init_irq_cleanup;
> +		goto free_irq_cleanup;
>  
>  	rc = ibmvtpm_crq_get_version(ibmvtpm);
>  	if (rc)
> -		goto init_irq_cleanup;
> +		goto free_irq_cleanup;
>  
>  	rc = ibmvtpm_crq_get_rtce_size(ibmvtpm);
>  	if (rc)
> -		goto init_irq_cleanup;
> +		goto free_irq_cleanup;
>  
>  	if (!wait_event_timeout(ibmvtpm->crq_queue.wq,
>  				ibmvtpm->rtce_buf != NULL,
> @@ -697,7 +697,14 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
>  	if (!strcmp(id->compat, "IBM,vtpm20"))
>  		chip->flags |= TPM_CHIP_FLAG_TPM2;
>  
> -	return tpm_chip_register(chip);
> +	rc = tpm_chip_register(chip);
> +	if (rc)
> +		goto free_irq_cleanup;
> +
> +	return 0;
> +
> +free_irq_cleanup:
> +	free_irq(vio_dev->irq, ibmvtpm);
>  init_irq_cleanup:
>  	do {
>  		rc1 = plpar_hcall_norets(H_FREE_CRQ, vio_dev->unit_address);
> @@ -707,6 +714,11 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
>  			 DMA_BIDIRECTIONAL);
>  cleanup:
>  	if (ibmvtpm) {
> +		if (ibmvtpm->rtce_buf) {
> +			dma_unmap_single(dev, ibmvtpm->rtce_dma_handle,
> +					ibmvtpm->rtce_size, DMA_BIDIRECTIONAL);
> +			kfree(ibmvtpm->rtce_buf);
> +		}

Can you explain this part?

The commit message addresses only free_irq().


>  		if (crq_q->crq_addr)
>  			free_page((unsigned long)crq_q->crq_addr);
>  		kfree(ibmvtpm);
> -- 
> 2.43.0
> 

Br, Jarkko

