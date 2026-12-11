Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8342C606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 11:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZDZ0WnH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm73Q5LmGz2yYY;
	Fri, 11 Dec 2026 22:42:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796989346;
	cv=none; b=Z2uuid09Mwxrw32ysrNSQ8TtD56feDbipRuYVPGmaCbpHw9y5s8r4AZ6O6x0NIQP2rZWJ5Qc9Xhft/AuRQWTHcthj5EoRDHPJnInooCWEJGO7/RMNAVmuE7/JyaxuUuDdITEyisk5Lon73f/3RbF9oNYHxA3zREODLNTdZooyerrcqKKSFCGbqZteynumIiqzmk08vudG7xZnDdbxgR5BA6htB270cTEZC6KQf4awCv6nbVASHLStdnzsly4w0+tljpVtdNyy3PwklcEmqdtVZRRy7uerR/WkBQI7v62FjZbQ9GusfnVRRW2hnaDoRpaU9MbvZ9YR+CtKvxchSmBOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796989346; c=relaxed/relaxed;
	bh=x+m3CAdKJLDQJaLQbyh+K/7y/Sa6QUeX5jUqcVAmc5E=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=WUhE8Ix2Ha8fYtamIYmVgrILaUgw3eY+mhBHYO8stLWIs+zq+mcxNwMoRHB+fWYe6hvnBivKYTBV21lU7LphOiV9KLPYC6q4WqVVuyeQa8jDhgKdRf8vfSE9EwRy7ArcBoyyhugsxH3a5L0jRm1ayGYeSb5CqfrVWyw7QIIARShi9p/muB0DvCffg3QNpYpt5n/Jrf1s5WgiXnJ78rE2fBaKcEW22yukhBc+03PgBw1/RFxLM6bOvNd9HVtypjC2yaPZ1KKRd0IOC7nZfaMtPysi8ordoqKKKmGkJl4mXrDKyi5QOXVldcsoHpIJGyxSZ2OHKNbaSuUlRRD5Cb7lPA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZDZ0WnH; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZDZ0WnH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm73Q0tgMz2yVF
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 22:42:26 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6FFE7409FA;
	Fri, 11 Dec 2026 11:42:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ECD71F0092B;
	Fri, 11 Dec 2026 11:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989343;
	bh=x+m3CAdKJLDQJaLQbyh+K/7y/Sa6QUeX5jUqcVAmc5E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RZDZ0WnHpjxxGrNAEkBUBkL3Z9qWBUMZrOWPwsNRLVprG4Yndy4GzCktRjytCLhRw
	 gct5i70H52+0ZZflv615SfaClcW0hq3HWG1P5qe34SJ7U+lQVwpiek2SYiZayIJ/sQ
	 7pZSIZcYQ7INkuNNv+FOXVVsFdE4iNkFTpGL6gsi33H8fPaNaYs/HkcgWrcBPEiN4u
	 4xc4ZDX3RxndtiMktrANQJV1Dj42EfuzN+toui+MeB2aSMzturBdNWXPnBcCsHZcu0
	 E1o7RioHITy3nClMmEiaUAs7hAECSRvWFfeTgDBsTq/oGfvo54zQN9jmKGXiMnE1Ju
	 CxHdbVzNsfr8A==
Date: Fri, 11 Dec 2026 12:42:19 +0100
From: Thorsten Blum <blum@kernel.org>
To: Rosen Penev <rosenp@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, open list <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] macintosh: macio_asic: fix macio_add_one_device()
 kernel-doc
Message-ID: <axvhm9HUXIvQF4_5@kernel.org>
References: <20261004234025.524281-1-rosenp@gmail.com>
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
In-Reply-To: <20261004234025.524281-1-rosenp@gmail.com>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Oct 04, 2026 at 04:40:25PM -0700, Rosen Penev wrote:
> The kernel-doc comment for macio_add_one_device() does not describe
> @parent and @parent_res or the return value, and describes @in_bay as
> a flag although it is the media-bay device the new device sits in.
> 
> Document the missing parameters and the return value, and correct the
> @in_bay description.
> 
> Assisted-by: LLM
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>  drivers/macintosh/macio_asic.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)

Reviewed-by: Thorsten Blum <blum@kernel.org>

If applied, the earlier version of this patch can be marked as
superseded in Patchwork:

https://lore.kernel.org/r/20260528202710.136904-1-rosenp@gmail.com

