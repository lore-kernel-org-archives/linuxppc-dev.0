Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D663B606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 22:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buHfCMw6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhj3l1Jdnz2y8m;
	Sun, 06 Dec 2026 09:00:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796508051;
	cv=none; b=Pc28h/G0R63FAZhxbbsinlfL0abcjbZwq2HgELNW85WW6XaG6xX0HArIKhZg3IyvP7R6jtLJvSAmJ6DbT6cOt++t3pnZdW1VwpTK1BGKPbIAQ8DsT1hvZFuzAaAK3uF4lH18g94f6PPAaL/CPhqOmfgqa296jNF9Iw0Dc7I2DyqBf0PYGz2MQk9bh11jUvrnbN0RmgA4ms9ZC5IyKLqbHVgJ+u0Mp+gL4QM+jiUyo52n0jCZlJQzjz7aG4kH9XgXSxuhirWEEg6UiCt2InCgCbZN4Z0gutHDU4VhJg5MrmtWV5ZReIjhxki8vzBGEIutnXVNT+48sUGOIpIqhPJy/w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796508051; c=relaxed/relaxed;
	bh=P0YQC3XtzF/AlwYcsA4N9cAAY6S/zzbBE5jTxn9sVqE=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=WwNvbAT2b6YVSu4R/CiDKCeoZ89LonwJiMVnLLwS7d0tWwJIt4iPM3wWKApMOLLGcJdlGB1lkXYPAPDnsffcbS5F8E6wT5b/mGImsKb/+XXYLlRFmRaQc1fDEO6gpguxYwe/yDTa9Zd/zlHXprYJlP4g9MSCoRycLWmDrVxKVXKdTP5u+zvFHraGpcZ1EUCBXqc36aU70PVU9BXvV6f/7bvlOlgdNBAWpdS3vRYxUhEas/u5ZMTAM+NQlrEWYBABWG0wvncRqjsSno0pxw7qRFBIJTpO78ty5Xr1LzJXZESQljYyz/GdQL9lK19Z1Cd0WAD1Zi83OM7m2ERZCcKifw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buHfCMw6; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buHfCMw6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhj3k2kp2z2y2R
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 09:00:50 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D3BC561168;
	Sat,  5 Dec 2026 22:00:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AEC21F00936;
	Sat,  5 Dec 2026 22:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508047;
	bh=P0YQC3XtzF/AlwYcsA4N9cAAY6S/zzbBE5jTxn9sVqE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=buHfCMw6qWeKwOZEoQ1ctYwzdCpIDoObxFeKt4CqqQUh1SzfYxoJdNOgG5gUGiBJy
	 eGiYBCIlGhvqYHrOtQD59tLQc0BOXka+J09IobLUYhJAgQrGk6d/HDdo9dNaYNiBjN
	 +zYL+QmEMbQTZjMdG4+uPVxzLUzVU8QXhBVISAuc1+3ZP1RZH9Qfk3xjiETHVSk4Xx
	 cGhpzuwlRtjdr6APn3U4SXrbPcTO6xiFP62w4XA7YduhkgyjYnNoXhNZso7Z/4R0d1
	 G9X6Jcp5v1cwdv3RQaYJ/oz2azR9idKef7ahqOXlEKtObiuB2KkX9ubD1eNz5cp2RQ
	 HtETN9GhImxSQ==
Date: Sat, 5 Dec 2026 23:00:42 +0100
From: Thorsten Blum <blum@kernel.org>
To: Manuel Ebner <manuelebnerli@mailbox.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc: fix kernel-doc warning
Message-ID: <axSJihJM6KLoxL3T@kernel.org>
References: <20261122182346.1479340-2-manuelebnerli@mailbox.org>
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
In-Reply-To: <20261122182346.1479340-2-manuelebnerli@mailbox.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 22, 2026 at 07:23:46PM +0100, Manuel Ebner wrote:
> Add 'struct' to kernel-doc to fix:
>   $ ./scripts/kernel-doc --none arch/powerpc/include/asm/hvcserver.h
>   Warning: arch/powerpc/include/asm/hvcserver.h:30 cannot understand function prototype: 'struct hvcs_partner_info'
> 
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
> ---
>  arch/powerpc/include/asm/hvcserver.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Thorsten Blum <blum@kernel.org>

