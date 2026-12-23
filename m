Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364D2606A334
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 01:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCjhLaTY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvFR32nTkz2yQl;
	Wed, 23 Dec 2026 12:54:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797990847;
	cv=none; b=CK1vPeR6UdaJTAHo9bI037ICKZIxKgxxnBl9zjmETKegRzVqxAqL86Rxw9T6Ym6iTFxxWNuBXKoW7brP6x9DGVhCxY0HSSYSRx2AJ4Ld8A5JJOIi+c4lzxdkfGFDuqaq/ChxSGJl9g/d4cb/47dbidgNUR4UI9BLqOSCRhY2c82XQvtMZCCPlhzcLIjuKtcwEElYjCqbJ/rKv4DErIYlOj9IfmqzKW5M/JD7ZcHvnay9nwSm64YB7MKZWzYnsMORfU57brit1GKlxK5I0IcteGUD7GQ67Q+YTbhMEZC8INmleqZeTk4/PFM2sw3T6uxb7tMUGvVlCvRniGmpJnHdaA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797990847; c=relaxed/relaxed;
	bh=byS/QfFiJqX2kPH4AyO1KIlEUnKTPb1IHJ/YOxAa2Uc=;
	h=Date:From:To:cc:Subject:In-Reply-To:Message-ID:References:
	 MIME-Version:Content-Type; b=QWZAX/ddwh4QKNDD0MtAc7dwVnoW4b1NbSnkpTsg9VhCv+Y+ZXsZka15/kRqbh5y5v/ztW3hAeZ+k70+MF60I+1DAT5E9C8E+wmgIhF3SXAXVZtqF8DA1Le+K4rroGpQ6RSs4mcFoC+9E3poeq5eMire+vau9qey5NTZzPh3aCHAcpumqAYtg9nGDQE/wZ7zh1bKDNxPEYPXuZzl0Nug78Ms1/w19kGX5e1NfX8R1lsKBCXeoF3SZikHkNI0l4shTTQzH8C9Tx1lo/IEppuCG0A/pJiDaVHtEu1AO3j9r2MQscrQi9TdtRynD8uCWvY9LZq0DDnnFO6/n9FWJaiKDg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCjhLaTY; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=sstabellini@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCjhLaTY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=sstabellini@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvFR22ccFz2yHD
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 12:54:06 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 60F9F61874;
	Wed, 23 Dec 2026 01:54:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD1DF1F000DB;
	Wed, 23 Dec 2026 01:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797990843;
	bh=byS/QfFiJqX2kPH4AyO1KIlEUnKTPb1IHJ/YOxAa2Uc=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=YCjhLaTYrV5kzLIO9fRjYQKGy8KJblzavSrZEBz0LtYSC01xBCdj1APshvMo0sTip
	 tRHjS3HMtpxPi2+WJLY4Kmg0dH/IhnNEB1w53DvXF8rKC1UdVHDKx6F56Cvby2SMuQ
	 eJSq3ig5iPni0KPkAOhE2X+jxaIYgjW5mv1rfOerelAI1+wIVv7DxopZtNi9Q/leIG
	 cPkRT/h+n+UkSlc4Apii5+1ggT/k49wbAqV9hSEdiWhaQGT/qlQej41Kvl19wIZKCi
	 A2OBnWz0rCMHhjaRvnHgw9VAW2Zq9O/CLGrfgTmcqok4SJDmXq0mVt/cM81mF4Pour
	 3tFIk810pY62A==
Date: Tue, 22 Dec 2026 17:54:00 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Yuho Choi <oss.patchbox@gmail.com>
cc: Juergen Gross <jgross@suse.com>, 
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
    Jiri Slaby <jirislaby@kernel.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, 
    xen-devel@lists.xenproject.org, linux-serial@vger.kernel.org, 
    linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hvc/xen: End foreign access to the ring page on
 disconnect
In-Reply-To: <20261222011206.1115572-2-oss.patchbox@gmail.com>
Message-ID: <ef2533c2-e234-c45a-cac6-7be550287f75@kernel.org>
References: <20261222011206.1115572-2-oss.patchbox@gmail.com>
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026, Yuho Choi wrote:
> xencons_disconnect_backend() puts the ring grant reference back on the
> free list with gnttab_free_grant_references() but never revokes it. The
> backend keeps access to the page after xencons_free() frees it, and a
> sysfs unbind frees the page while the backend still has it mapped.
> 
> Use gnttab_end_foreign_access(), which revokes the grant and, if the
> backend still maps the page, keeps a page reference until it unmaps.
> 
> Fixes: 02e19f9c7cac ("hvc_xen: implement multiconsole support")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


