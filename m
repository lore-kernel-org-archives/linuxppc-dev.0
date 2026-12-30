Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086B3606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 21:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6EsxLom
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k02c05VsQz2yMK;
	Thu, 31 Dec 2026 08:03:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798664608;
	cv=none; b=Jg1Ud454lNSHwdQQyQFhSG0Z939/EfliW0XnZdbh+onlQS5IrOIZcUlhOKgBtFcZGZ52babCs5VnKv5UWwaXjxzLX7OzGmmJ+tknnJmsgHHmDc09L5HVYDOJboQn1T1fm9/R2yLP/i91bk4lSwdRJMgft+ZMRWZVWjDVHOVlMkxL+eduav+VDbLJyifIl9QjjqT2IkhF/TGVenQ3fV+Hd6pYkjY81x/6XLHsQDbtaXfew3BlLmkhTEgFGa7cCvgKEu3d/fjBQEYwNTHLOaDyGTK0v7QTSfOk3GFiB04E+bjLTURmIQNfFj6cPvOAliHh4IELs2bmZyxqSDUv9PS1Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798664608; c=relaxed/relaxed;
	bh=t6bmm1dRQZRh/UsIq5Hy6Em3OfZ7maL7x523DD2kYQo=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=UrdMMujj3OGhVQ/JmeiTUQ7JhMXHOMwtcgDpU0bHtr0QMS+gMED2ONBeLjEqaoKovPg1ydsWHugG8O8anAn3e8WVZBSJocVTPjMs+R5Tf9OS3Fw7sXxXaf3AMOhXPmGKND63irfk+djdSIbHVwtt5E+MxNqGVrNJt+UYF58D8szgC5MkbvE1a4Gd9uiScbaGlAr/DwccS5estApJlkZiKREajgop3ym3X7w0JXMz5zCqYWx/+BLMOFdUHyadfHLskP48HfEFLUzI1CPDhYCJffq73kERelb51Sw+raG3IsTMKTewYh+UnVLuCoX+vAvT2q7y/9lewUjq2jFzWAXbkA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6EsxLom; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6EsxLom;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k02c01ZCJz2y2T
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 08:03:28 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7D4F060603;
	Wed, 30 Dec 2026 21:03:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D51BF1F000DB;
	Wed, 30 Dec 2026 21:03:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798664605;
	bh=t6bmm1dRQZRh/UsIq5Hy6Em3OfZ7maL7x523DD2kYQo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J6EsxLomJvCcGrZxUouWC1dZb3wcwi85n6A8oat1gETSXEYfEt1hSvdyl/5ogFj7e
	 a9uHpdlMj3rjSHjhnY4kNGOCBojYOILFSVvyrF0esmyKH5Q2IE86FLNlPRvE9POth7
	 vLpqWzz2QSTNnGoJpc1jKGZslX/arfyiBAhbdrLyHWhlbjxiwH2DbYb8SoGMyom3dF
	 NoYRpmh/OSG54bC/tYO+8dESuwV/3wRKMM/F3/7I2FirMUgjzkDdBy2ro88n144JNH
	 1aXL/T5BJFrRvbTyEmWAO4TxtgnqMFJrEYeO6p1VAWva6cJDgBsqI3wGWaoca31nCt
	 EHEfNZ4c4kaeg==
Date: Wed, 30 Dec 2026 13:03:23 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>, Josef Bacik <josef@bacik.io>,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH net] net: kunit: align build_skb() sizes in
 gso_test_func()
Message-ID: <20261230210323.GC2538@quark>
References: <20261224030047.407161-1-ebiggers@kernel.org>
 <20261230125648.50cbca03@kernel.org>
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
In-Reply-To: <20261230125648.50cbca03@kernel.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 12:56:48PM -0800, Jakub Kicinski wrote:
> On Wed, 23 Dec 2026 19:00:47 -0800 Eric Biggers wrote:
> > gso_test_func() passes misaligned frag_size values to build_skb(), which
> > places the skb_shared_info at a misaligned address.  This causes a crash
> > in frag_list_non_uniform_sg on ppc64le due to a misaligned access fault
> > when executing atomic_inc(&skb_shinfo(skb)->dataref).
> 
> No longer applies, please rebase on latest net/main & resend

Looks like someone else fixed it first:

commit dcf01c1acc95f3f9bdb8b6f951cc35aaa28b94db
Author: Xiaolei Wang <wangxiaolei01@kaihong.com>
Date:   Tue Dec 22 03:04:40 2026 +0000

    net: net_test: fix skb_shared_info alignment in gso_test_func()

