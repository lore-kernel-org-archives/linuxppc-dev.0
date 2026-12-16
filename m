Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981F0606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 23:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjAfIsHT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqW7t037Pz3bV5;
	Thu, 17 Dec 2026 10:58:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797465481;
	cv=none; b=N8NzbwoYgZxXdTivg7bEHJTY5RprX54TQ0NujmzIHmmTFUdPv8PKnUvbEq4ko051HSTYga/8Fb7lbGEOBS81booH3CbVhXEmWsx0ch9i9ecQNX7xS2CDid/D24tL1fgp4CQaV7iGpWGZ+h42zV8AWP/ua15nlitb3KNsqw0ZcOpE4ID7JsIXPREe7lX9coXI1oubJwaUltKZKiq/8fdIrYW5CHdcVEqcLAXfSc6O9oJ/W5AHI710MYv33nguc9Pxs+PElQjINauA4svRMtBlOPu2WSywoUECuAFw0NmWONYL2SW3xVGtPmfac5P1iOxGiVskO1ggvRajoLjM8e4GmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797465481; c=relaxed/relaxed;
	bh=qXCa0oP4svj2Xf3QWCLghSIjnzuvp+4eI2oOuG+CrEw=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=HLodSAOKe3YIH2V9H6uiCtE7W3bxKrQ2JUZFK7Kla0+EEIN9J3imgOyS71jkjMi1kYPLOZNLLJtjtT9fRBGVizj5H8Eht6cpEb4efJlQoMtsKpJ6CZAk5yR67FJw92Tyx1ZXj4V+f5ilQFpF8kz37tl6gqCy9nvxxSz2mbATk08FzWqGXOFUP1b7fq+nkBhqbSR4qMrgc30eYk4WnYzX/0G2ekK1V5TsdAppEPDXr8gEtDkdwbRPtFruDl9ZrlA9G8bl4xEo8ZZnxh+bhSmkpW9/NONoDbZf9wA4fw9+HpgUeiU7+d6X8iJFOnhWvpxbPeRA6b9CTCPPX9EfmuNITQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjAfIsHT; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjAfIsHT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqW7s0SS6z3bSw
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 10:58:00 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 90A174683B;
	Wed, 16 Dec 2026 23:57:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04F551F00936;
	Wed, 16 Dec 2026 23:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465477;
	bh=qXCa0oP4svj2Xf3QWCLghSIjnzuvp+4eI2oOuG+CrEw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hjAfIsHTgX1GqsoGDVs95E5tyJFBaWQ3zmRRcaZfX+1bl0wpeleKFw0C8mhr+YJIZ
	 TXUuIKVEwyx1Ym/rURA7+X67pGrEXZEKfINNhlk1yU1BVapm9ejrOQEOEK1lYpKWkx
	 5JuSUkyjrRseyU+R4iek9ptqdvrCvl0K8zFDrg+kn5VOsmDQokaHOWtlBW50SHZ9kn
	 L/2+Gt3c8HdB3FzctM4ZKvdBF3bd189UBTMPe72umpb6oDp2yXwAQ8Alf/X3S9J3fh
	 UKxo9u/K5VrOPytGyE7aNi9zW8LLuIDf17rm6z5h9qtE/oVQPj/Gj51qZ8MdV0aLPS
	 zmnSaQbROGzlw==
Date: Thu, 17 Dec 2026 00:57:52 +0100
From: Thorsten Blum <blum@kernel.org>
To: Jeremy Kerr <jk@ozlabs.org>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Stephen Rothwell <sfr@canb.auug.org.au>,
	linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com,
	Thorsten Blum <thorsten.blum@linux.dev>
Subject: Re: Ozlabs patchwork very very slow very often
Message-ID: <ayMlgI0oVkMAXY-8@kernel.org>
References: <8f6e5825-9468-4499-9bbd-4588a1eccc94@cs-soprasteria.com>
 <13ad3474-77c1-4edf-9d35-5af102bf7d43@kernel.org>
 <9f14b4080d6581db6ccdd61dd0fef938d79ff10f.camel@ozlabs.org>
 <ae23692a-afc7-4c10-82b6-3af032c66355@kernel.org>
 <c63e11a819ae5b0700d577c0696d85e7d808b586.camel@ozlabs.org>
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
In-Reply-To: <c63e11a819ae5b0700d577c0696d85e7d808b586.camel@ozlabs.org>
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 11:23:21AM +0800, Jeremy Kerr wrote:
> Hi Christophe,
> 
> > For some time now, I'm facing a new problem with patchwork. I very very 
> > often get a 502 PROXY Error with below text:
> > 
> > Proxy Error
> > 
> > The proxy server received an invalid response from an upstream server.
> > The proxy server could not handle the request
> > 
> > Reason: Error reading from remote server
> > 
> > 
> > This hapends after the Anubis query has succeded, so it is unlikely a
> > problem with Anubis.
> 
> This occurs when we hit application server connection limits; so
> clients that have passed the Anubis checks, and the request is being
> handled by the patchwork application server.
> 
> I can bump that limit up a little, but we do need to be careful on
> hitting machine capacity there.
> 
> > There are days it works, but the problem occur more often than not.
> 
> Do you have any detail on that? I do keep an eye on things, but a
> general time and/or frequency (what is "very very often"?) would help.

Most of my requests end up with the same proxy error. Just now, I had to
reload https://patchwork.ozlabs.org/project/linuxppc-dev/list/ 4 times
until it worked and I got through. The error seems to occur at random
times/intervals, but it happens rather frequently.

Just my two cents.

