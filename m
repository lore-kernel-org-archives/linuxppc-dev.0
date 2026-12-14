Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EEE606A330
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 16:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFwN1afq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp4yL6bvYz2y0B;
	Tue, 15 Dec 2026 03:14:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797264890;
	cv=none; b=Jt+b5CrSA8Rj9qJ701N3rz+yMxe6uaPGfjItVpHjnM8+NCY2kup1+OeUjkfQ812I262AOEijJo1q0cR3goW3012CT3MLnu7+gOVLMkQ03rOSIFx7VN5/L68RKTH3TBJ1D/bBp3hznVL6LTkyftbzX/4cK8q2VKigJNC1nW6kLfoQCvyrzWOkUzred99LmfrHM5fm5vJ/+R6pWaHHtUGHf+8o1T52VtgE2PUpu2LppJLNto14J2RYvx15eXxML9LIXGNfvpG0MLE3owlRmRaO8wdEPu2mQ8jvrB1JBP7D2slrTuIljlfw4GWqrI8tWj5IscRVa0QtrEK/XFAoBmfLRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797264890; c=relaxed/relaxed;
	bh=ailAhdGudUOIB0/RLnbnSd6mvcU63CWJGSSsJ+8KIIE=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=fsS5Gk85Dp6lOauz5qtT5edeNiDkkVn6Wv3mTEslT5iA1aX322aP0dVXdATdg2LURJecT+clnbIDq9o7WWkBvEJV+G0FvtdxjXbrPltLLrNdQo7HI0kC4f78YO5f2L0fcrVznJdo95MfEziN76kqkRKhGkT2O0UJ3yIUI+OhCfh34c1LYbaNE3nZPIV6nsqI2JG7DfoMU3UWHkXxgnCpCRVm8v8JEo7ZY6t0/uaVpuRu2QRljGvvgHGyHFvVApnPFzHA7Jd8QuHJhlyP+vHd6JnIC7ssAdwo3a1ErnTwBc3/kLfI4ZPbmlLpnLjeMn/fyxTUbmRdfg17SRgqOfJGYA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFwN1afq; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFwN1afq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp4yL0hrrz2y06
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 03:14:50 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1C3EA62264;
	Mon, 14 Dec 2026 16:14:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6F8D1F01568;
	Mon, 14 Dec 2026 16:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264886;
	bh=ailAhdGudUOIB0/RLnbnSd6mvcU63CWJGSSsJ+8KIIE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KFwN1afq/Aqx1cYnqwTnBt9Czx19YgGxDwzwLd9bVKmdv4esXgIAo/nuiS/cjH/Et
	 mAMir5q1fd02PkHCtuqCcCpGKxFuF8TpuGMeSfw7lxGLwXxMVx2q+Vi1Fjrcc99BMv
	 kwbFJu6BL5A4HaqYRdNH2ZIyFtk+g6Em2YKv5l4XXUl7iWHsrKz6n+YMU19UQGKmuV
	 4pudGv98HIArQC2H4xHGRlX2O866ZKPimx7aqpmf18RvJBo4Af9UB4QYeDYgRETqkh
	 VHbc+sQIlZ2jbCtPDK9JptK0gfwPrTkRzhbFT1O3l504SfR5di6oBQprDWg9XYdXuk
	 3JJCrA+x8q1+w==
Date: Mon, 14 Dec 2026 17:14:41 +0100
From: Thorsten Blum <blum@kernel.org>
To: Nicolas Schier <nsc@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Thomas Huth <thuth@redhat.com>, Ard Biesheuvel <ardb@kernel.org>,
	Helge Deller <deller@gmx.de>, Arnd Bergmann <arnd@arndb.de>,
	Masahiro Yamada <yamada.masahiro@socionext.com>,
	linuxppc-dev@lists.ozlabs.org, Andrew Delgadillo <adelg@google.com>
Subject: Re: [PATCH] powerpc/boot: Avoid creating arch/powerpc/boot/arch and
 subdirs
Message-ID: <ayAV8f2arlbAbR-6@kernel.org>
References: <20261210214621.85392-2-blum@kernel.org>
 <ax_6W0KLDKcPNu_6@levanger>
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
In-Reply-To: <ax_6W0KLDKcPNu_6@levanger>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 03:16:59PM +0100, Nicolas Schier wrote:
> On Thu, Dec 10, 2026 at 10:46:22PM +0100, Thorsten Blum wrote:
> > The boot Makefile includes $(obj)/ in its always-y entries. Kbuild adds
> > the prefix again, creating an empty arch/powerpc/boot/arch/powerpc/boot
> > directory.
> > 
> > Use paths relative to $(obj) in always-y so Kbuild adds the prefix once.
> > In wrapperbits, reuse hostprogs for the host tools and prefix both lists
> > with $(obj)/. Prefix the always-y entries in extra-installed with
> > $(DESTDIR)$(WRAPPER_OBJDIR)/.
> > 
> > Fixes: 8a78756eb545 ("kbuild: create object directories simpler and faster")
> 
> Did you pick the correct hash?  I do not think this is the correct
> reference.

Yes, I think the Fixes tag is correct.

Let's take wrapper.a as an example, with $(obj) = arch/powerpc/boot:

$(obj)/wrapper.a                # listed in extra-y (now in always-y)
  -> $(obj)/$(obj)/wrapper.a    # prefixed and added to targets
  -> $(obj)/$(obj)              # directory derived from targets, which
                                  commit 8a78756eb545 started passing to
                                  mkdir -p

The double prefix already existed, but commit 8a78756eb545 started
creating directories from $(targets) in O= builds. Commit cc8a51ca6f05,
which Andrew originally tagged, extended that behavior from out-of-tree
to in-tree builds.

> Acked-by: Nicolas Schier <nsc@kernel.org>

Thanks.

