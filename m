Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358E5606A334
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 05:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iUeWrry2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvLRt66MLz30VL;
	Wed, 23 Dec 2026 16:40:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798004410;
	cv=none; b=H2y9sG9rerfBgXhPYyrBz7le/6UvUtaKUlir+bcPJKwIs/KwhiOxQ80kBDQBhPTjH+HDCw7jEkknXCfp6tPBeHsDxPVk6jNM36LJUV6ZaczG3SGAi6IaYvSb08gQIa1PUJ3UzupuLVNAKxdWAoSBV4eYWCnfy+cDzJv6991fUfHMeW5jmu/qPCpzRSTjUZNMYOMvy0dmnoseQ4im48M4qz4OVZWy21M2tuAKf4lBB4X6lGAU+OC/CNwAwwbNs20yy9o/1lhlcwJ81CuW0SRDzYGoKUMeDIKlxDobgnt7GsukwdCxSnFItOZ3LX0/XMPldp/sQsZxy28XcDC4NXB5yg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798004410; c=relaxed/relaxed;
	bh=QFjng7uQFoelpkUkpOHm0Lg7ttgRHp/pJZFb/cEeZdQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=UDhawHDsGl5mo0yMpFVN2OjeffJn76wOXAFPoc1bqkG8u4BuA5lDjJKLmcfG/vEp1h3iWLY/2Ilp+LaawA8m3n8aREL4gR0zX30pQF32zPYqrulYQE31vtMaR14g4M+4m0tR3cCz6qZwSfzU96EEbn/Av+/gPXb5PLcDvp/eZeJSRcSRjZDArlYAcXBTKk7iURAtdNk0rUYD6x9GtC2bwNvCmz6upmLVUsyOVEgAZdaWrOCoE7MNer+9NwfEjaEIk8gRojaEt1d5PZq2nHlJ1iWxiDXwx7+V0IBuQ9KZTl9kD49s/x3SPYSZ/CekCE6WiAplODmNMXcmcdApwMoeTw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org; dkim=pass (1024-bit key; unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iUeWrry2; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=gregkh@linuxfoundation.org; receiver=lists.ozlabs.org) smtp.mailfrom=linuxfoundation.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iUeWrry2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linuxfoundation.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=gregkh@linuxfoundation.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvLRr4yX6z2yPq
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 16:40:07 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 06BF36110B;
	Wed, 23 Dec 2026 05:40:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45B321F000DA;
	Wed, 23 Dec 2026 05:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798004404;
	bh=QFjng7uQFoelpkUkpOHm0Lg7ttgRHp/pJZFb/cEeZdQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iUeWrry2JsHugT27MJqdaXMirLQlvQwCp1KQ1ncgpl1+qqg4OKXoxc09zBG40De2w
	 m+82vJxDx1eJH0e26WdMrqQ4IGbLj+ljTQnLlo5ygu8sFyHR+IJ0HIiP186j/6Y9Vh
	 x4x8BYkNVDLteWy5v6YbVLznuPULkjhGKB18Phis=
Date: Wed, 23 Dec 2026 06:35:08 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Srikar Dronamraju <srikar@linux.ibm.com>, maddy@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org, christophe.leroy@csgroup.eu,
	linux-kernel@vger.kernel.org, ritesh.list@gmail.com,
	npiggin@gmail.com, mpe@ellerman.id.au
Subject: Re: [PATCH 03/11] powerpc/setup: Remove stale
 ppc_do_canonicalize_irqs
Message-ID: <2026122326-dallying-thespian-20d8@gregkh>
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
 <20261222133726.206675-4-sshegde@linux.ibm.com>
 <aytK7tyzYcude9wa@linux.ibm.com>
 <a39c3161-76b7-4f12-b814-48c43db10188@linux.ibm.com>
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
In-Reply-To: <a39c3161-76b7-4f12-b814-48c43db10188@linux.ibm.com>
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 10:12:34AM +0530, Shrikanth Hegde wrote:
> Hi Srikar, thanks for going through the patches.
> 
> On 12/23/26 9:45 AM, Srikar Dronamraju wrote:
> > * Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-22 19:07:18]:
> > 
> > > -#ifdef __DO_IRQ_CANON
> > > -/* XXX should go elsewhere eventually */
> > > -int ppc_do_canonicalize_irqs;
> > > -EXPORT_SYMBOL(ppc_do_canonicalize_irqs);
> > > -#endif
> > > -
> > 
> > If exported, they can be used by modules outside the kernel tree.
> > Now those start failing. Should we deprecate first and remove?
> > 
> 
> AFAIU, there is no stable kernel ABI for out of tree modules.
> 
> https://www.kernel.org/doc/html/latest/process/stable-api-nonsense.html
> "Kernel interfaces are cleaned up over time. If there is no one using a current interface, it is deleted. This ensures that the kernel remains as small as possible, and that all potential interfaces are tested as well as they can be (unused interfaces are pretty much impossible to test for validity.)"
> 
> 
> > I am not sure if anyone is using but need verification on whats the removal
> > process for exported symbols.
> > 
> 
> I don't know if there is any standard process.
> greg, is there one?

The process is "if there is no in-kernel user, remove the export".  As
you point out, we do not, and really can not, care about external kernel
modules.

thanks,

greg k-h

