Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDECC606A33D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 18:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k2hq7XdD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrbMj3zFcz3bsR;
	Sat, 19 Dec 2026 05:12:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797617521;
	cv=none; b=enhEMd1OhJvZ/TFjR3YjGibYGFHI0sCzEDaERYEen3r+X+udb7vFC9yvcxL1FVhQLF2ta8s3hqCo70MgT9WFLvsmOcEWnJ6L8w0zMg8wTiwcXi9S04vCNgXTONgOPUs5/mN5/+WxxtvO6A2EyvaKWmfQ1RXB+MWTLW5J4DogEpMoQQbOQNvhkMlPGULG7/hLTRchQD9T523acLWVnFB2SwFgkiozF+HGk8SL0Fxz3qZKMYP8T9NpvhCsYi6M/dx0X3HVUYmB4+r92ybf866Rqg9h/WLaxNhdREBvhVHMelcTAnWa8q5M/NyYPJ60XePsjPGxqLaKxsa6JxQEMjuhlg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797617521; c=relaxed/relaxed;
	bh=7PfE5paxkdnNhfLouVcAy8TJFgKx3vxRdR8OgsxzBMQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=BkYnxf5WaCcWrFvNz6Q/dV3er2GWGLqZCdzV//q3gbQEj9VB+BbjWWcdGmGtkUAQObh3DgQzUX7nMTLgj6l3Rg5vGrUXbSdotVBGthtstuf1nKO+XqdRDW9AuV+MI3lNi7jfpfZjJwBVQJrjTd8p2WBmACAKfFWM3soXeWvA1k+ZZ5N5PgQmdUiKS6VAGb0vJcRKKMhplUaAYgOUuYpesZLKWnRUhEKX7ctOEv5Zqh4hH6CugqOX9hD3RC9z7cPJOXv1xxtzl20zWkUC4v8KX21MTnDXR85FZHYg0gW6isql73bA19YmXOQFL0S5eZA/1WSs6RmbUhxvyTtgt7I2Qw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org; dkim=pass (1024-bit key; unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k2hq7XdD; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=gregkh@linuxfoundation.org; receiver=lists.ozlabs.org) smtp.mailfrom=linuxfoundation.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k2hq7XdD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linuxfoundation.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=gregkh@linuxfoundation.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrbMg53R8z3bs2
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 05:11:59 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A87F960CCC;
	Fri, 18 Dec 2026 18:11:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD1CE1F000DA;
	Fri, 18 Dec 2026 18:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797617516;
	bh=7PfE5paxkdnNhfLouVcAy8TJFgKx3vxRdR8OgsxzBMQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k2hq7XdDdB1uhk0gFxoKaZ3lgr1ZsX4JjBr9LrqHMcBrSaBVGZ9phrPGFAZ/ytq2W
	 csF5lSXbjcfy9AT9Dl+anwjyooXpY5EZnJLI36Ul23wByHghszDD+hNI5Z987TBnWX
	 lAyIcdRPepH9CvXjpoICP2XRi8lpjXWfrtFwMQMk=
Date: Fri, 18 Dec 2026 19:11:48 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Serhii Pylypchuk <sergiydjan@gmail.com>
Cc: Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: gadget: fsl_qe_udc: use GFP_ATOMIC in ch9getstatus()
Message-ID: <2026121843-confirm-despair-7e0e@gregkh>
References: <CAM6ZSYzoZGp2M7hPH2qJoiQAg5QZueRKzAjw8f-qGu61yR95TA@mail.gmail.com>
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
In-Reply-To: <CAM6ZSYzoZGp2M7hPH2qJoiQAg5QZueRKzAjw8f-qGu61yR95TA@mail.gmail.com>
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 06:24:43PM +0100, Serhii Pylypchuk wrote:
> ch9getstatus() allocates a USB request with GFP_KERNEL, which
> qe_alloc_request() passes directly to kzalloc_obj().
> 
> However, ch9getstatus() runs in hard IRQ context with udc->lock held via
> spin_lock_irqsave():
> 
>   qe_udc_irq()                     [registered via request_irq()]
>     spin_lock_irqsave(&udc->lock, flags)
>     -> rx_irq()
>       -> qe_ep0_rx()
>         -> ep0_setup_handle()
>           -> setup_received_handle()
>             -> ch9getstatus()
>               -> qe_alloc_request(&ep->ep, GFP_KERNEL)
> 
> Allocating with GFP_KERNEL in hard IRQ context while holding a spinlock
> can sleep and trigger a "sleeping function called from invalid context"
> bug under memory pressure. The other IRQ-path allocations in this driver
> already use GFP_ATOMIC.
> 
> Use GFP_ATOMIC instead of GFP_KERNEL.
> 
> Signed-off-by: Serhii Pylypchuk sergiydjan@gmail.com
> ---
> Found via static analysis on mainline 93204efc9; not tested on hardware.


There is no patch here :(

