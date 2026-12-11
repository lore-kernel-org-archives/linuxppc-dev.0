Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F8D606A697
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 12:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=KjIG3WS0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm7hF6Tmlz2yYs;
	Fri, 11 Dec 2026 23:10:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796991053;
	cv=none; b=Kdxyka1QCKuC5QB9Sw8cyGhdEVhg9ZRc+fY3U3TdTRlJu0zIbbhP5Ecz3mqw9oW7fK7HNHflPi/KQgSX4WdRMGLitGgs0OZSHlZEtLyRGq1E8a/z0OqWvKhospyBX1sPl+XpyFlxhOeCp77NMW2sqDgcA61RfAwHAt9QrVqR56tynZVPBzVPipUywuuEyxZqT3R9D8/01iFxqe1oc+Pm1U0INx4F8+DJXYrWPoo6fmXUFMYSFB2xwAJzqhzOPTeZdRBY8zqMrPva9UyxR9gDbItSMLQP5GKoqfet7IFTvzIW7XnZL7tUdbMzQQ5+rISpG2mY8FogMnV4dgCt2nkGgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796991053; c=relaxed/relaxed;
	bh=dq01yB4iVjShTAOqsQe6rNE5GJC6/e8hdB+AalC61Gg=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=hxkIQAUq+9Enm92p4uPSF+j4n75y6gV6eLfZCiz9VtN6UquoSAWNXibPPePMPKSUOjX8jAVg0f6d0brAMm4/v0EuR/XcPPM2+lItaBPMeAq12cfh8PqrI8GyNksC8BMZKXyHga3iCZnhBR3mG1UiZBMEbKGUnphIp8yrPGBuhPpu48Qk8QUlAxju8ikQE+WCo5jsFv60SLUjyQNR342Iu6epeOHyqfo2mYR81/W9nTYfTiDfh8bg22qBSSZNjtAEqvvjlUlgH2/cJ37y8fItkLnSIGboi7XjCWoqtK0IUenCCJSlyihdtiVuuAu8Xu9BuTj0FCQmPRjQv9XHnRx7vA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au; dkim=pass (2048-bit key; unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=KjIG3WS0; dkim-atps=neutral; spf=pass (client-ip=180.181.231.80; helo=abb.hmeau.com; envelope-from=herbert@gondor.apana.org.au; receiver=lists.ozlabs.org) smtp.mailfrom=gondor.apana.org.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=KjIG3WS0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gondor.apana.org.au (client-ip=180.181.231.80; helo=abb.hmeau.com; envelope-from=herbert@gondor.apana.org.au; receiver=lists.ozlabs.org)
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm7hC0xKVz2y2f
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 23:10:50 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=dq01yB4iVjShTAOqsQe6rNE5GJC6/e8hdB+AalC61Gg=; 
	b=KjIG3WS0vPlY4XDpyWXUUAtn7/pnJqyfrirVCZ8zOLE/uGHeZbd2UuthFxnqObUVrgXaDDQBX4b
	t6FnT/TUHO4mx5T9E+C7f2zjeAckidt+k1gtNNZl0J9ovmUoEPTNef3pe3TyFmlHh+ZzNJC5MyKHY
	sNIyes7UpeNZvWDHtHso/5I3CHGOldKD9gwE8D8OmLTRPEzoXS0XuvKlI20QqKeNMGcVX/sqa3uRi
	a0GKpr8Moz1jicnGNlBzAul4hyNMZNAYM8fS1liVuiukcnMUJeUnS5zKBdOh03XLUAeWJ+0EnNe3Z
	NwoMBj0mvmtaJUANe7yI7ADN7PhEgEFKPsTA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzST-000000082a4-3ycN;
	Fri, 11 Dec 2026 20:10:42 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:10:41 +0800
Date: Fri, 11 Dec 2026 20:10:41 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: zzjas98@gmail.com
Cc: "David S. Miller" <davem@davemloft.net>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Yang Li <yang.lee@linux.alibaba.com>,
	Jonathan Cameron <jic23@kernel.org>, linux-crypto@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: nx - Fix double of_node_put() in
 find_nx_device_tree()
Message-ID: <axvoQfNSyMxBb0TP@gondor.apana.org.au>
References: <20261201-kbug-l002-nx-powernv-v1-1-88a8525bb802@gmail.com>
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
In-Reply-To: <20261201-kbug-l002-nx-powernv-v1-1-88a8525bb802@gmail.com>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 02:36:44PM -0600, Zijie Zhao via B4 Relay wrote:
> From: Zijie Zhao <zzjas98@gmail.com>
> 
> nx_powernv_probe_vas() walks the children of an NX node with
> for_each_child_of_node_scoped() and passes each child to
> find_nx_device_tree(). When the child is a matching NX FIFO node and
> vas_cfg_coproc_info() fails, find_nx_device_tree() drops the child
> reference with of_node_put(). The caller then returns the error, and
> the scoped iterator drops the same reference again when it goes out of
> scope.
> 
> The helper never took a reference of its own, so the put there is
> wrong. It was correct when the caller just returned, but
> commit 1406f0f34402 ("crypto: nx - add missing call to of_node_put()")
> added a second put in the caller's error path, which
> commit f7738c07b5fe ("crypto: nx - Simplify with scoped for each OF
> child loop") later turned into the scoped iterator cleanup.
> 
> With CONFIG_OF_DYNAMIC the node refcount is decremented once too often
> when NX VAS configuration fails at init, which can make
> of_node_release() complain about a bad of_node_put() on a node that is
> still in the tree.
> 
> Remove the put from find_nx_device_tree() and leave the reference to
> the iterator that owns it.
> 
> Jonathan Cameron pointed out this double put in 2024 while reviewing an
> earlier conversion of this loop to the scoped iterator, but no fix
> followed.
> 
> Found by a static analysis tool.
> 
> The fix and this changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Fixes: 1406f0f34402 ("crypto: nx - add missing call to of_node_put()")
> Link: https://lore.kernel.org/all/20240204210804.0febf2fc@jic23-huawei/
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
> ---
> The put is removed from the helper rather than the caller because, since
> the switch to for_each_child_of_node_scoped(), the caller no longer has
> an explicit put to drop. The same one-line removal also applies to trees
> that still have the explicit of_node_put() in nx_powernv_probe_vas().
> 
> Testing:
> - Compile-tested on powerpc (allmodconfig, W=1):
>   drivers/crypto/nx/nx-common-powernv.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/crypto/nx/nx-common-powernv.c | 5 +----
>  1 file changed, 1 insertion(+), 4 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

