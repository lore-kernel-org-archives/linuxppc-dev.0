Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3737B606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 06:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=DyktfAGp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jggvV31ksz2xns;
	Fri, 04 Dec 2026 17:05:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796364310;
	cv=none; b=VsvXi20ps6eZmJgO3uYppsOQZSXPsyr2I4sjCaoyJB7NZdyUMJ8ZWD2uszTB4KrSRRH5n9zBUETX7SIHCyL2bJ1eOOw4jGOzK2b5N3Rg/RWOwlYl3d5NSrsaek5+ABNfTfpi1TXk5X0iaRk6aMLv9S3FqbNchsaRDCqqRCO5wBxNeVZraerw30EZhJnP2OklOJ4YRdxPQtyKwvwVLYCmCMyeWWq2PLh0+Z3V3O88cJeYnM61HvKr4D5mh9Tk5u/Di6hFdUq766EpNDD1+wybtQqO5aD5aXOI3K5Z38lb39l2v8Q2Pyl4PRppZepW5gz1cM8bKCtKDfsYi+CJieR/OQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796364310; c=relaxed/relaxed;
	bh=8zeJcCAbJKk/oD/i9AC1YSVgn//g2LQg1U0WZj7bQwA=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=nka+KXGhP6R8lRmRbasf4Cv4L2PQxEoC6rdN6++i6JNHdsv0MN3INbjEs2VpKSLZ5sMtv4NL2ygz9sk/YSvfvvP95UhUYgiUuGgZVJP/KFhd65U69XyLEHdxHiH4vJxwsAP7ysDWEM8p8wwyveqTpEQrgx7NN8VSjhRVIQT2cE//w5D19oEAZffg3nakltq75IQnIetgrdNTK4a0JOFDGCEbqc7VL1B7f8p0UJuLNJpbT+3pKVcb5388RZFFc0KLISmMhvkVMYRuCCsEf3gpWwiVuw9gek8szpt7qHF5fOrGAgqxh0rr+cJk9PV66ZG49gtgU/BM7m1xMMxnCg+i+A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au; dkim=pass (2048-bit key; unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=DyktfAGp; dkim-atps=neutral; spf=pass (client-ip=180.181.231.80; helo=abb.hmeau.com; envelope-from=herbert@gondor.apana.org.au; receiver=lists.ozlabs.org) smtp.mailfrom=gondor.apana.org.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=DyktfAGp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gondor.apana.org.au (client-ip=180.181.231.80; helo=abb.hmeau.com; envelope-from=herbert@gondor.apana.org.au; receiver=lists.ozlabs.org)
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jggvR5rFWz2xGr
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 17:05:06 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=8zeJcCAbJKk/oD/i9AC1YSVgn//g2LQg1U0WZj7bQwA=; 
	b=DyktfAGpSXdLJyK6YKFLPyd6JxUXzYNgJQ2rfpwVEwvE8uSLF78Uc09XeZaqJTUiy2yfoBlh7JO
	jULyeGOzc5JyKcBWHeje3Lfj4u3KGGWSU8XO+var8CVHNvTuYy5dTqUkbpoKVHdkHd2oPx5cM7wYY
	xbNrtukhYpUu03Htp5s7q4bygDW7bYgoVArD6j3wriMBYCBdDSyeT7gNI2p0HjSQmCub3djy21Uag
	5wNLeOEXsICytbaV0D0Dcf2UiP+usUjktPMTPF3+pfLoy75XE1bn0BW0xlEvZoX8uFI5ZXGQXwiAv
	uhKT0PlEPUBwuq4NxB6Qa3Dm0uKw9TCJhfyg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xZMPW-00000005FAK-2jB6;
	Fri, 04 Dec 2026 14:04:47 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 04 Dec 2026 14:04:46 +0800
Date: Fri, 4 Dec 2026 14:04:46 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Horia =?utf-8?Q?Geant=C4=83?= <horia.geanta@nxp.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Aleksander Jan Bajkowski <olek2@wp.pl>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Antoine Tenart <atenart@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	Bulent Abali <abali@us.ibm.com>, Chen-Yu Tsai <wens@kernel.org>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Corentin Labbe <clabbe.montjoie@gmail.com>,
	Dan Streetman <ddstreet@ieee.org>,
	Evgeniy Polyakov <johnpol@2ka.mipt.ru>,
	Haren Myneni <haren@us.ibm.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Kim Phillips <kim.phillips@freescale.com>,
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
	linux-crypto@vger.kernel.org, linux-sunxi@lists.linux.dev,
	linuxppc-dev@lists.ozlabs.org,
	Longfang Liu <liulongfang@huawei.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Meenakshi Aggarwal <meenakshi.aggarwal@nxp.com>,
	Meng Yu <yumeng18@huawei.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Nicolas Royer <nicolas@eukrea.com>,
	Pankaj Gupta <pankaj.gupta@nxp.com>,
	Pascal van Leeuwen <pvanleeuwen@insidesecure.com>,
	Paul Louvel <paul.louvel@bootlin.com>,
	Robert Jennings <rcj@linux.vnet.ibm.com>,
	Sahil Malhotra <sahil.malhotra@nxp.com>,
	Samuel Holland <samuel@sholland.org>,
	Seth Jennings <sjenning@linux.vnet.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Srujana Challa <schalla@marvell.com>,
	Stanimir Varbanov <svarbanov@mm-sol.com>,
	Steffen Trumtrar <kernel@pengutronix.de>,
	Thorsten Blum <blum@kernel.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Weili Qian <qianweili@huawei.com>, Zaibo Xu <xuzaibo@huawei.com>,
	Zhiqi Song <songzhiqi1@huawei.com>
Subject: Re: [PATCH 00/10] crypto: Assorted bug fixes across crypto drivers
Message-ID: <axJX_jhO9JU-kgsp@gondor.apana.org.au>
References: <20261123151055.2533735-1-lee@kernel.org>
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
In-Reply-To: <20261123151055.2533735-1-lee@kernel.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 23, 2026 at 03:09:51PM +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> None of these changes have been tested on physical hardware.
> 
> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
> Cc: "David S. Miller" <davem@davemloft.net>
> Cc: "Horia Geantă" <horia.geanta@nxp.com>
> Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
> Cc: Aleksander Jan Bajkowski <olek2@wp.pl>
> Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
> Cc: Antoine Tenart <atenart@kernel.org>
> Cc: Bartosz Golaszewski <brgl@kernel.org>
> Cc: Bharat Bhushan <bbhushan2@marvell.com>
> Cc: bui duc phuc <phucduc.bui@gmail.com>
> Cc: Bulent Abali <abali@us.ibm.com>
> Cc: Chen-Yu Tsai <wens@kernel.org>
> Cc: Claudiu Beznea <claudiu.beznea@tuxon.dev>
> Cc: Corentin Labbe <clabbe.montjoie@gmail.com>
> Cc: Dan Streetman <ddstreet@ieee.org>
> Cc: Evgeniy Polyakov <johnpol@2ka.mipt.ru>
> Cc: Haren Myneni <haren@us.ibm.com>
> Cc: Herbert Xu <herbert@gondor.apana.org.au>
> Cc: Jernej Skrabec <jernej.skrabec@gmail.com>
> Cc: Kim Phillips <kim.phillips@freescale.com>
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: linux-crypto@vger.kernel.org
> Cc: linux-sunxi@lists.linux.dev
> Cc: linuxppc-dev@lists.ozlabs.org
> Cc: Longfang Liu <liulongfang@huawei.com>
> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
> Cc: Meenakshi Aggarwal <meenakshi.aggarwal@nxp.com>
> Cc: Meng Yu <yumeng18@huawei.com>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: Nicolas Ferre <nicolas.ferre@microchip.com>
> Cc: Nicolas Royer <nicolas@eukrea.com>
> Cc: Pankaj Gupta <pankaj.gupta@nxp.com>
> Cc: Pascal van Leeuwen <pvanleeuwen@insidesecure.com>
> Cc: Paul Louvel <paul.louvel@bootlin.com>
> Cc: Robert Jennings <rcj@linux.vnet.ibm.com>
> Cc: Sahil Malhotra <sahil.malhotra@nxp.com>
> Cc: Samuel Holland <samuel@sholland.org>
> Cc: Seth Jennings <sjenning@linux.vnet.ibm.com>
> Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
> Cc: Srujana Challa <schalla@marvell.com>
> Cc: Stanimir Varbanov <svarbanov@mm-sol.com>
> Cc: Steffen Trumtrar <kernel@pengutronix.de>
> Cc: Thorsten Blum <blum@kernel.org>
> Cc: Tudor Ambarus <tudor.ambarus@linaro.org>
> Cc: Weili Qian <qianweili@huawei.com>
> Cc: Zaibo Xu <xuzaibo@huawei.com>
> Cc: Zhiqi Song <songzhiqi1@huawei.com>
> 
> Lee Jones (10):
>   crypto: caam - Fix descriptor buffer overflow in caam_process_blob()
>   crypto: marvell - Fix AEAD key buffer overflow for SHA-384/512 HMAC
>   crypto: nx - Fix bounce buffer copy overflow in decompress()
>   crypto: sun8i-ss - Fix scatterlist array overflow for HMAC requests
>   crypto: hisilicon/hpre - Fix buffer overflow on odd ECDH input size
>   crypto: talitos - Remove duplicate IV unmap in AEAD encrypt path
>   crypto: safexcel - Check scatterlist errors before max() for in-place
>   crypto: qce - Pass mapped scatterlist count to qce_dma_prep_sgs()
>   crypto: qce - Terminate RX DMA channel if TX preparation fails
>   crypto: atmel-tdes - Update output IV before clearing busy flag
> 
>  drivers/crypto/allwinner/sun8i-ss/sun8i-ss-hash.c  |  7 +++++--
>  drivers/crypto/atmel-tdes.c                        |  7 +++++--
>  drivers/crypto/caam/blob_gen.c                     | 12 ++++++++----
>  drivers/crypto/hisilicon/hpre/hpre_crypto.c        |  5 +++--
>  drivers/crypto/inside-secure/safexcel_cipher.c     |  7 +++----
>  drivers/crypto/marvell/octeontx/otx_cptvf_algs.h   |  2 +-
>  drivers/crypto/marvell/octeontx2/otx2_cptvf_algs.h |  2 +-
>  drivers/crypto/nx/nx-842.c                         |  5 ++++-
>  drivers/crypto/qce/dma.c                           |  8 ++++++--
>  drivers/crypto/qce/sha.c                           |  9 +++++----
>  drivers/crypto/talitos.c                           |  4 ----
>  11 files changed, 41 insertions(+), 27 deletions(-)
> 
> -- 
> 2.56.1.750.gf70dc682cf-goog

Patches 2-10 applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

