Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A62606A331
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 12:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=Ro/uHCzd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqqZ10Qhpz3blv;
	Thu, 17 Dec 2026 23:18:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797509896;
	cv=none; b=AHEjFWY17QRqvWscMFiMsSK/A7o+LFw4UYIV+s9p0cRTsOj6iK0q9hm8sOmPAdtbB4jtn0iYUHMBjM8ucEUg56UBmkwREV9AY1LXrPAvokPU9dMNWQEKFP3XyMDV0yLEuLnlsfWDiERurv27ooRAiTO+GDVU9mz3bOInW2K2rRcklqrw/Ln6F4OI9YUrizlmqUz2WRZl0MdPjqMOce+oQQCy6jfcQ4xg71sq3aO3MLYaFJp6pxsYzmMnj6ifrKtRi26JEi4LMMT3BbCkeyAliHdkW+CmdMpwPMFTQa65F8te6fj5jOZ88cYdBh87CNeiEfgPAr5F9/ESDXoDd0nQkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797509896; c=relaxed/relaxed;
	bh=6OPhIZkwpe5dPprNPELtRdBbzVCsmOtkjPUIucBuqkU=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=YSE+zOGD3a0iAaHJjOfAYYZEKkom7Kzrg2EIU72FHr5immqbN9UV9+RAyXkvR7goOkAqsfR5DnfK6WgCTnSmTn0GyVFVagIDX7acGFdZVdN2sNJSIQnmERsazEqs2FLX6EcNB8iStg2Ky8nL5bzcH+Z7uGp2kIWGFVkOagqApvBdiGkvG8CMIQoi8fciCltSyEZBrMA4atLXXXGdZ6aVNmYsloalq+cLAO/EUz/g7jq7IBsozZAhl1ZOssYrK3ByxsV/YYWUzEaGFat93GQWgJU61xXDJCJlUjpgsYcp90RTiacumXku1RPSK7utoWCdXCJUo9f81MPbYxx8dnkLbQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au; dkim=pass (2048-bit key; unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=Ro/uHCzd; dkim-atps=neutral; spf=pass (client-ip=180.181.231.80; helo=abb.hmeau.com; envelope-from=herbert@gondor.apana.org.au; receiver=lists.ozlabs.org) smtp.mailfrom=gondor.apana.org.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=Ro/uHCzd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gondor.apana.org.au (client-ip=180.181.231.80; helo=abb.hmeau.com; envelope-from=herbert@gondor.apana.org.au; receiver=lists.ozlabs.org)
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqqYy5Blvz3bfY;
	Thu, 17 Dec 2026 23:18:13 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=6OPhIZkwpe5dPprNPELtRdBbzVCsmOtkjPUIucBuqkU=; 
	b=Ro/uHCzd0U24BySeKXISNzyWFlJRDoI4lMkYglXxEzfOsb5SIiB1ltN1vnKZmGM6Mjw+H0W1Rm9
	vnhr9MnOadQUaEdgejdU2nVJ/fKZ45dAZWT1YVJFeiAUUcWCszPJF2C2ZyqMJG8sGrEAQEpbKVdAs
	aDITOXKNDhiFRYB5UAt+eQfSDnvpOj7b+27w3LDfIYHaYVBFm9f3E/3C69maZPTiLKzOw/4FML++c
	5l9hkQdj6t+GkO7+8dH1gVx5KLKJmUUxea0DllJtMBXWRU3Dh35omNK2+jyvY6iEdS6H3S/IbWQog
	JqDHzohA2yWe1fUvspICyrFABflrpPvKIIYQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAQd-0000000AK8m-3lnb;
	Thu, 17 Dec 2026 20:17:49 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:17:47 +0800
Date: Thu, 17 Dec 2026 20:17:47 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Horia =?utf-8?Q?Geant=C4=83?= <horia.geanta@nxp.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Brijesh Singh <brijesh.singh@amd.com>,
	Bulent Abali <abali@us.ibm.com>,
	Changwei Zou <changwei.zou@canonical.com>,
	Dan Streetman <ddstreet@ieee.org>,
	Dhananjay Phadke <dphadke@linux.microsoft.com>,
	Evgeniy Polyakov <johnpol@2ka.mipt.ru>,
	Gary R Hook <gary.hook@amd.com>, Haren Myneni <haren@us.ibm.com>,
	Joel Stanley <joel@jms.id.au>,
	Johnny Huang <johnny_huang@aspeedtech.com>,
	Kim Phillips <kim.phillips@freescale.com>,
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org, linux-crypto@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Neal Liu <neal_liu@aspeedtech.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Pankaj Gupta <pankaj.gupta@nxp.com>,
	Paul Louvel <paul.louvel@bootlin.com>,
	Robert Jennings <rcj@linux.vnet.ibm.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Sahil Malhotra <sahil.malhotra@nxp.com>,
	Seth Jennings <sjenning@linux.vnet.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Thara Gopinath <thara.gopinath@linaro.org>,
	Thomas Huth <thuth@redhat.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Tudor Ambarus <tudor-dan.ambarus@nxp.com>
Subject: Re: [PATCH 00/12] crypto: Fix DMA mapping, bounds, and error-path
 issues (batch 2)
Message-ID: <ayPS6xjKrGW-QSng@gondor.apana.org.au>
References: <20261211171522.144882-1-lee@kernel.org>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211171522.144882-1-lee@kernel.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 05:14:07PM +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This second crypto batch fixes twelve DMA-mapping, bounds-checking,
> buffer-lifetime, and error-unwind bugs across crypto drivers.
> 
> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
> Cc: "David S. Miller" <davem@davemloft.net>
> Cc: "Horia Geantă" <horia.geanta@nxp.com>
> Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
> Cc: Andrew Jeffery <andrew@codeconstruct.com.au>
> Cc: Ashish Kalra <ashish.kalra@amd.com>
> Cc: Bartosz Golaszewski <brgl@kernel.org>
> Cc: Billy Tsai <billy_tsai@aspeedtech.com>
> Cc: Brijesh Singh <brijesh.singh@amd.com>
> Cc: Bulent Abali <abali@us.ibm.com>
> Cc: Changwei Zou <changwei.zou@canonical.com>
> Cc: Dan Streetman <ddstreet@ieee.org>
> Cc: Dhananjay Phadke <dphadke@linux.microsoft.com>
> Cc: Evgeniy Polyakov <johnpol@2ka.mipt.ru>
> Cc: Gary R Hook <gary.hook@amd.com>
> Cc: Haren Myneni <haren@us.ibm.com>
> Cc: Herbert Xu <herbert@gondor.apana.org.au>
> Cc: Joel Stanley <joel@jms.id.au>
> Cc: Johnny Huang <johnny_huang@aspeedtech.com>
> Cc: Kim Phillips <kim.phillips@freescale.com>
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: linux-aspeed@lists.ozlabs.org
> Cc: linux-crypto@vger.kernel.org
> Cc: linuxppc-dev@lists.ozlabs.org
> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Neal Liu <neal_liu@aspeedtech.com>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: Pankaj Gupta <pankaj.gupta@nxp.com>
> Cc: Paul Louvel <paul.louvel@bootlin.com>
> Cc: Robert Jennings <rcj@linux.vnet.ibm.com>
> Cc: Ryan Chen <ryan_chen@aspeedtech.com>
> Cc: Sahil Malhotra <sahil.malhotra@nxp.com>
> Cc: Seth Jennings <sjenning@linux.vnet.ibm.com>
> Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
> Cc: Tan Siewert <tan.siewert@9elements.com>
> Cc: Thara Gopinath <thara.gopinath@linaro.org>
> Cc: Thomas Huth <thuth@redhat.com>
> Cc: Tom Lendacky <thomas.lendacky@amd.com>
> Cc: Tudor Ambarus <tudor-dan.ambarus@nxp.com>
> 
> Lee Jones (12):
>   crypto: caam - Check sg_nents_for_len() errors in rsa_edesc_alloc()
>   crypto: aspeed - Use software fallback when cryptlen exceeds DMA
>     buffer size
>   crypto: qce - Do not free unallocated dst_tbl on CCM decrypt error
>     path
>   crypto: nx - Account for hdrsize when sizing compress() bounce output
>   crypto: nx - Avoid 32-bit unsigned overflow in decompress() input
>     check
>   crypto: ccp - Validate firmware-returned blob lengths before
>     copy_to_user()
>   crypto: talitos - Include eptr upper bits in
>     unmap_single_talitos_ptr()
>   crypto: talitos - Check dma_mapping_error() in talitos_edesc_alloc()
>   crypto: talitos - Check dma_mapping_error() in AEAD setkey handlers
>   crypto: talitos - Check dma_map_sg() return values in ipsec_esp()
>   crypto: talitos - Check dma_map_sg() return values in
>     common_nonsnoop()
>   crypto: talitos - Sync SEC1 bounce buffer for CPU before reading
> 
>  drivers/crypto/aspeed/aspeed-hace-crypto.c |   3 +-
>  drivers/crypto/caam/caampkc.c              |   5 +
>  drivers/crypto/ccp/sev-dev.c               |  30 +++++-
>  drivers/crypto/nx/nx-842.c                 |   5 +-
>  drivers/crypto/qce/aead.c                  |   2 +-
>  drivers/crypto/talitos.c                   | 101 ++++++++++++++++++---
>  6 files changed, 124 insertions(+), 22 deletions(-)
> 
> -- 
> 2.56.1.987.g2ec0ab4260-goog

All applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

