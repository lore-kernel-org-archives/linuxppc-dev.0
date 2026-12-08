Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C39A606A33B
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 12:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEM40AUm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkJPW6lCzz2xqL;
	Tue, 08 Dec 2026 23:36:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796733407;
	cv=none; b=IfT2gpxwkbbzrdZZKwMWEVetZYsncOkCe24Kt7drSnqJQXurz0HtXiWoIPyF79yoVZ6odwvRu4Xep3RBKfsafCNjXEOn/Q+PWCL/S6LDSMJVPlomkaJpqlgBBR3QDyeoESayPe18hLQIoC24eK+mHuBW+6kL4T8rHCbbJ8/m8PiPjicmp0fKRdfCL+IFuImRN9STujtAQN8jCAwmEudKVVxeEaJY3j7QFabhFbbwFa3hG9LBhiU5M11RT7Ragdg5UemRD65F2mLLwLSG0C3fT2qJx7yTNTDt+cABUYvhJxklgMABY+MJqU4WiUVLwc8Jfrcti97rW3Q4o4a4n4aWwA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796733407; c=relaxed/relaxed;
	bh=cKag641L2Fv3KfHNE24TUGPafJVWE4iKlXghO/lcZZ4=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Ia5NHOsykEN3qK9peP4gu2R5FnlCRIOxIqpqL1Dc9goZuyjgz8hgjOScmkpcwYgYU5gxaor/eA2vd9eVXnMpXWQNxrtUY43Y4SAy9NjYKPWWMG2fWvBLNZ/WYlDPVRuS2By1z0edn9RnH2TP/Y8isyIytgeziR61BgD6sEp2MwfEKzCHqArSDLvnuawvQpeGIJMqiV1dnNGm9SQmwZ2ZepJ3Qyk8lafwhG2R1f8geL58zCwVm6bo1gaImoSbrb7pfB7PXEaJwplXhbxCy5tCb3rjS/PxHJuM+xDlMaKDOz7d90C8jyoL6cZTuTS7s5rwFSBm+RCkqv3ZR4QU7Dl/kA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEM40AUm; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEM40AUm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkJPW2J2Jz2xfK
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 23:36:47 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2C13E600DB;
	Tue,  8 Dec 2026 12:36:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DACC31F0092B;
	Tue,  8 Dec 2026 12:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733404;
	bh=cKag641L2Fv3KfHNE24TUGPafJVWE4iKlXghO/lcZZ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mEM40AUmXy3rt2HIIrWimp6XTLt+dEiaR9RQusbBv6ClBVcW7I4YSSpXyzdECt6fm
	 9l1gzFXuX763ejbpr6l0fl6DLGuawNL1NvRQMOCcyD3v4zAA30AWcJUp4CEcIXjx7/
	 M7K4AWGilQUn7ya0erQrMGyQfRWGqLbhepOy1BQ+al+KuCeGePGyXVWa8bONxgqmsR
	 DfUgabvI+qhjPxvzAGELpyd8KlQRMAaBMz2xsVdtRAcyFyKicm23wFuHyY4lVnb8B2
	 Je1MJQOJj8rFxTiLJ+SMK0j56AUbpbCMnwllHqEvojOtULVFmWsSMAEjeTGms7VImm
	 TpBUEKJjLYMuA==
Date: Tue, 8 Dec 2026 12:36:39 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Ritesh Harjani <ritesh.list@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 2/2] KVM: PPC: BOOK3S HV: Use ksm_disable() for secure
 guests
Message-ID: <axf5yInkmI6oQUt4@gremlin>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com>
 <0500fbfbb98776091c89584155368610095b4dd5.1794537345.git.ritesh.list@gmail.com>
 <aw7bdETexi6sYIdb@gremlin>
 <ld60uv4f.ritesh.list@gmail.com>
 <axfylkW0wUOBPu0C@gremlin>
 <jylkufnl.ritesh.list@gmail.com>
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
In-Reply-To: <jylkufnl.ritesh.list@gmail.com>
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 05:51:18PM +0530, Ritesh Harjani wrote:
> I think this Patch-2/2 will cause merge conflicts with this change of yours [1].
> Since both are making changes in the same file to the same function.
>
> Since your patch will go via MM tree and this via PPC tree, so I thought
> maybe I can wait for your patch to land in Linus's tree first.
>
> [1]: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/arch/powerpc?id=73ddf791f24945b66114d520a33935548524d111

Ack, OK seems reasonable.

--
Cheers, Lorenzo

