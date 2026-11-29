Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FCB606A332
	for <linuxppc-dev@archiver.kernel.org>; Sun, 29 Nov 2026 22:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYv6lza0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jd29r0BwPz2y8F;
	Mon, 30 Nov 2026 09:38:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795991903;
	cv=none; b=hdjhH9l4LTwSXdzJ2tV5T/9Jd6mOchT713akJAKpEvGCnjLul7q00NRdRqxpYm2EOZPOOJcjLaoo3rtjJzwDV6pQdz8C+CsIwf7d/f+BSNVKsWvLpT2MeZybWRmmtMRBUm+I1C8ljzfFuDN2nW59IWcpqOSGBcyKyr3CbNQwNBA3x0LeHIiZy9WxXBxLT6eUileeX5uACAOM/tqaoJiuuAS9TyhdDwjxhXcCHCp/UPBv3/QQSEQtEvahrCCrAcwqpL+RUqQj7Kd+ZYgZ3T+emr2oATThbJCVl1FphHFst7pEF8PebCmMuhcAo9mwVc2IykiIxtXQuCm5LHU45w2oPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795991903; c=relaxed/relaxed;
	bh=7ZZIyZYziHKt4MAy7vscp1A7EfTYb8xW5wBXuhi57iQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=oyyHQjY0LpmVRBnRwP3e7S6YGxs/0sbpxzYY5qgHIZ8e6zZqCPOD54KTeWYNgajeLvVXqn9VsKNMrFoArWLFVq5NrurK8WvCGeQBbowNdPyMtHCMsDtcCLtUsMZ5P+pIFnV5IiiLC79237k6pMZLhu2FYd4CLiFctfJ3y1g4o78GTcczeNtZpYmw6BLM5vo+YzHM9IXxHMhLf4ja3ShbGuL4mDwy9JFL/Qn1zJXNliDx5JnKoiwyjG3AvkC7Gn1iHPebF/CeQjToYC0wcQoDeNU+9weLdWtc8ayHaCYm0DflhBNtpfkZHR63u1ya4fe3HxAndj/bZFqb1LjiFHMlAw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYv6lza0; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYv6lza0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jd29q11rnz2xLq
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 09:38:23 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5008344902;
	Sun, 29 Nov 2026 22:38:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7DEA1F0092B;
	Sun, 29 Nov 2026 22:38:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795991900;
	bh=7ZZIyZYziHKt4MAy7vscp1A7EfTYb8xW5wBXuhi57iQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NYv6lza03zN9C7MX8gcXk9OeuMTrsHwfKFDKrHX5Dsf5MZA2LjstPJXE8CTpqSQOq
	 5Z6CMN/GwOYM2BVtk2amRNsGbJ6pi+WuVqV43sF64bJJU5hxGDGm1OdN/kHbupAcps
	 niRYQSgg6rUbUW00Q0AVukDuZoCSr9/SP4Hbvh0bPo/pkc1rvjrbSMQcA/6Dx0oS9+
	 /8/nW8zxHRDex62AEAoT3c9uzrajRorTJNNr7XdgspXeGYHPsEutXmc+UitQMvRHZw
	 u2wk/ME/ud/52wuDtnDEYZj4WU87/0y7Iadh3Mvq5I9RbeuKR2VvFgJG26KfG2Vq7P
	 tZ36Ghac9Ki5w==
Date: Sun, 29 Nov 2026 14:38:18 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Dickson Wu <dickson.wu@certik.com>
Cc: stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>,
	Sam James <sam@gentoo.org>,
	Herbert Xu <herbert@gondor.apana.org.au>, leitao@debian.org,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	linux-crypto@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: Re: [PATCH 6.12.y] crypto: nx - fix nx_crypto_ctx_exit argument
Message-ID: <20261129223818.GA2118@sol>
References: <20261128-nx-612-v1-1-7610a67512f3@certik.com>
 <2026-11-28-1-daily-reply-0015@kernel.org>
 <CAFaZ9epBAggphEZeRKXcFxPdtFaDP720czVTi3+R_=33XQ2QBA@mail.gmail.com>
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
In-Reply-To: <CAFaZ9epBAggphEZeRKXcFxPdtFaDP720czVTi3+R_=33XQ2QBA@mail.gmail.com>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 08:03:36PM +0000, Dickson Wu wrote:
> On Sun, Nov 29, 2026 at 06:59:42PM +0000, Sasha Levin wrote:
> > This is an adapted backport of 4e67f504ee9d ("crypto: nx - fix
> > nx_crypto_ctx_exit argument") rather than the upstream diff: only
> > nx_crypto_ctx_skcipher_exit() changes. Could you get an ack from the
> > crypto/nx folks (Herbert, Eric or Breno) on the adapted version first?
> 
> Sure, thanks Sasha.
> 
> Herbert, Eric, Breno: could one of you take a look at the 6.12.y
> version above? 6.12 predates 9420e628e7d8, so the shash exit path that
> the upstream fix changes isn't there and only the skcipher half
> applies. It's a one-line change: nx_crypto_ctx_skcipher_exit() passes
> crypto_skcipher_tfm(tfm) instead of crypto_skcipher_ctx(tfm), so
> nx_crypto_ctx_exit() gets the crypto_tfm it expects. It's build-tested
> only, since I don't have NX hardware.
> 
> An Acked-by from one of you would let Sasha queue it.
> 
> Thanks,
> Dickson

Acked-by: Eric Biggers <ebiggers@kernel.org>

- Eric

