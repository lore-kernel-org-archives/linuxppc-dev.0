Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1471F606A687
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 17:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gr/VogeA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp5yQ5nh9z30FB;
	Tue, 15 Dec 2026 03:59:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797267598;
	cv=none; b=okIY5u9MDYoNyqCmglFtJl+1bnKCmn8cgba4osNkq9hVTFqRLyJV0ouP3sRX9kwlXipVIq+37s2uvUe5N90wltH0Dl2VfKMj1e3+TSu7mRN9ckGPevs7eH9bafl62jtZ1e8JYKlGwooi/gGzlutqEx1M3xtRXNZDSacT/naP4jzHA8RGzxaNDIhWcXBDxJW9Ejh4MxhK+pHjCbIOKJurQ8vlYsID0v9YsKvmjfJQQaxxS5vWVeulOjB/8LTPMrBFtjZaOqEeJe2wRFsaieMTJkFOVTzsPYZT0yrBznnkNT6zXw5yllZqkbYYkxj2dS4cKhHe91y5rLNoDhEzv/a4pw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797267598; c=relaxed/relaxed;
	bh=E3bphvprgJCuoXxQ/pwYHBURn/vtrAUED8arUjeSYbA=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=aHKx+OUUOnT5qom26e8I7QdruCqu1M+2nZIVperrIrz5322MwVGD5NXEvtOqAlfeYrxRvw5FZVbMhEt46U7RDha1MZYjQb4NZRdTevnDWSjA0Z6qrOjpT3JemVaBELB05r5vWStzykw0To2vJhazW3e6TYhkf4xhLYVcipj9HtdrkfGYnyA1Dxx8+3EPilVrtvSaxntiZlsvMyQ+yW6+3oiYS48PTONz/6ZHypP4QgDoX7HJ14B95ezuR7CZ77e7NVmK1+nwlGk17cb4437eEMFNiq/yoxqqc8k+ALCyTJbllr2GPbvh2G08CD5DvHr1IjE++OJv7PqRZsLGSO53Tg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org; dkim=pass (1024-bit key; unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gr/VogeA; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=gregkh@linuxfoundation.org; receiver=lists.ozlabs.org) smtp.mailfrom=linuxfoundation.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gr/VogeA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linuxfoundation.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=gregkh@linuxfoundation.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp5yQ1bdJz2xLG
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 03:59:57 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1767543B3E;
	Mon, 14 Dec 2026 16:59:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E9271F01565;
	Mon, 14 Dec 2026 16:59:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797267595;
	bh=E3bphvprgJCuoXxQ/pwYHBURn/vtrAUED8arUjeSYbA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gr/VogeAuGzcMeva1rORtiTcIyKMBEbSs4yaHUUP6MKdx3hF/OK5I6glRqlTdry/j
	 gQdu1LlId5bjUd7ZghK6nnPz4HWAd8giO68GaylkOHGR9rFw3BRjIyX490WN15wKle
	 Zz/GRIAc4UPvpq0+SSO6jtcPCF2OKOxrAu3bmWac=
Date: Mon, 14 Dec 2026 17:51:48 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Elkin Cruz <elkin@google.com>
Cc: Jiri Slaby <jirislaby@kernel.org>, linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	llvm@lists.linux.dev, irogers@google.com, stable@vger.kernel.org
Subject: Re: [PATCH] tty: hvc: avoid publishing ERR_PTR or waking NULL
 hvc_task
Message-ID: <2026121427-angelic-release-e0f8@gregkh>
References: <20261208234731.1916602-1-elkin@google.com>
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
In-Reply-To: <20261208234731.1916602-1-elkin@google.com>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 11:47:31PM +0000, Elkin Cruz wrote:
> hvc_alloc() uses atomic_inc_not_zero(&hvc_needs_init) so only the first
> caller invokes hvc_init(), without serializing concurrent or subsequent
> callers. This exposes two crashes in hvc_kick():
> 
> 1. hvc_init() assigns the return value of kthread_run() directly to the
>    global hvc_task before checking IS_ERR(), leaving an ERR_PTR() in
>    hvc_task on failure (or briefly publishing a task that is then
>    stopped if tty_register_driver() fails). A concurrent hvc_alloc()
>    (or a later caller after hvc_init() fails, or an interrupt calling
>    hvc_kick() from virtio_console) then passes an ERR_PTR() or NULL
>    hvc_task to wake_up_process().
> 2. While the first hvc_alloc() is still inside hvc_init(), a concurrent
>    hvc_alloc() skips hvc_init(), registers its console, and can reach
>    hvc_kick() while hvc_task is still NULL.
> 
> Create the kthread unstarted via kthread_create() into a local variable
> in hvc_init(), publish it with smp_store_release(&hvc_task, task) only
> after tty_register_driver() succeeds, and then wake it with
> wake_up_process(task) so khvcd cannot miss a concurrent hvc_kick()
> wakeup while hvc_task is still NULL (if tty_register_driver() fails,
> kthread_stop() cleanly terminates the unstarted kthread). In hvc_kick(),
> order WRITE_ONCE(hvc_kicked, 1) with smp_mb() before loading hvc_task
> via smp_load_acquire() and checking for NULL so Store-Load reordering
> cannot stall a wakeup.
> 
> Fixes: 3e6c6f630a52 ("Delay creation of khcvd thread")
> Fixes: f76a1cbed18c ("hvc: ensure hvc_init is only ever called once in hvc_console.c")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
> 
> I am trying out new Clang static analysis checks for kernel bug
> classes, and they flagged this code as possibly buggy. The findings
> were triaged/fixed and commit descriptions were drafted with help of AI,
> then checked against linux-next (not runtime-tested on hardware).

With the changes here, you have to find, and then test, this on real
hardware before we can take it.

thanks,

greg k-h

