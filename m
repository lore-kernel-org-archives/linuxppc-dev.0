Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 280A7606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 20:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgcatwxR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k02SP2ChDz3bYf;
	Thu, 31 Dec 2026 07:56:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798664213;
	cv=none; b=EGfWqwSnNHT2tj3fnXr63Wpqm8swm9yBnVBfX5k9bse9Gi9jDbMWb6L7COPZ6nNTXZyILa6eHvHrA7aI5SArW1c0C1W8jguT5+10kOUFOA3XMxzNl4wPbnGoXyrvj7kikSmrODq+rwo67/tEqIGNscTO4CCAwHDvjqmNv2mDpqns2ri2usxJc4CJgA8g3jCEOGvriM9f0nehYPNnAe8WwbIeZB1AJgdvJifKCPO5Ucak06OV7dajsNc2xGuYkE9HpLWqBhSUYJ20atLg8wSZzwXmzhspsSa7EHFd+B4oXaQbgv6e4Rm/R/1xgtUqFDV5BK4gcGZ+TMc4jwFjO7n0rw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798664213; c=relaxed/relaxed;
	bh=MVhCXWRhPhHSjfmoSzWzQhWl+qq+mDWr1QtArQ9Xr7A=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=RtW2IuU0Y/Rl6whqVP+AaMXUMJf/nGvcuaNRKswyb+X3Urb85fkNKCr5RTC29pX1OFhe6pKVv7PQJWQKcC5PC29GBrrEB3UJcJyNhVkN4wKNgdDQK26z7/6hmfCVl8VR5zsWKWKW1IJj6BQZOBCuq1q8u35umfuquzRJgxa6WwMkvbQmJ0gSQinkFBRY904TpEV0hUJNPDWeumKmMN5snEr7HE7i8jDV46RDvW3pWwWPwlb8wpKY8lU6KdxLwAZP0nl8ghkwCSnnqAVuSIACZsagKxaSrXuXHBOFjlnPmVqZ4w/F6c1VbALuHo/r1hdm94xyZnk+OBICtKhfKEqSkw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgcatwxR; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=kuba@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgcatwxR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=kuba@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k02SN3m3Bz30gY
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 07:56:52 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 87A984460B;
	Wed, 30 Dec 2026 20:56:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2459F1F000DA;
	Wed, 30 Dec 2026 20:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798664209;
	bh=MVhCXWRhPhHSjfmoSzWzQhWl+qq+mDWr1QtArQ9Xr7A=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PgcatwxRsLgbJsE05NuCvxYaspJURZzalILnwkAiemtNbBZRIUT8pgcCczp7vQUb0
	 PNXy0P8W3dr2BGkcy8SHMtt5tyQ4xZLH5tM7fGCA/FxPaQu7uLVlhFAefpwjy/JjzC
	 Rx4UyL9ErI5BR0Pj3tpvPHSFNT2c/PXNbBNK1+A6Bt68x2HrR9NytZa5dmS1/xLRfb
	 RU5UNE950joTVU9fEM8OmwMyPMc09DeqS3iETR2E/oUWh+whFZWyC4XMVSd2y64+VQ
	 45aU1OcFo4KbO1p3doYDBTtUJlYw48voFS2efTw9kV/jG7Wls470o1UuCxrxpwZpCr
	 s8vsrw7g6WSzg==
Date: Wed, 30 Dec 2026 12:56:48 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, "David S .
 Miller" <davem@davemloft.net>, Simon Horman <horms@kernel.org>, Josef Bacik
 <josef@bacik.io>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH net] net: kunit: align build_skb() sizes in
 gso_test_func()
Message-ID: <20261230125648.50cbca03@kernel.org>
In-Reply-To: <20261224030047.407161-1-ebiggers@kernel.org>
References: <20261224030047.407161-1-ebiggers@kernel.org>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 19:00:47 -0800 Eric Biggers wrote:
> gso_test_func() passes misaligned frag_size values to build_skb(), which
> places the skb_shared_info at a misaligned address.  This causes a crash
> in frag_list_non_uniform_sg on ppc64le due to a misaligned access fault
> when executing atomic_inc(&skb_shinfo(skb)->dataref).

No longer applies, please rebase on latest net/main & resend
-- 
pw-bot: cr

