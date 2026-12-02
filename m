Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405BA606A325
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 00:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D/Vi+l0M
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfJs765tYz3fDy;
	Wed, 02 Dec 2026 11:43:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::429"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796172203;
	cv=none; b=dI/W/hU66nAeZpmCBja7EbeKm3FXSLllxxPVoE2kN7ctKUp+jfArofbB/7yzpHzc5k0PDDVsCya77W6W0ULPbpNpotOrb+Kk0Vv4z+PUr//2e+eQjoW8+gT89k/hSGCIEUkgssg0S1t+dGadhUHLtkrgvaNo3Ft1KgFc7MIAss9fWWn1RvFZ+kam5c4NpJ3TdUyJYJquVF78eA9lECbukcMmAArP/xuLksuyPN4TYm+cr4xnDLNl2Q3/UDIfCxppmJNBqSxHDVY2wY5orXWDDUSLg4GBo4j90/pkfYcDm1HAMBAPG4GBpTyFTV7S8ExqhBJhTQCUaBbeFxKPRHAgRA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796172203; c=relaxed/relaxed;
	bh=ZrMeLTokZx/+4406euuxnma1+9qjYH/zMwC5RsNeJkk=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=XTRdwrP1D4AKgg6pVJtVBtCsZRj6TmVVXFtfzhqQ5erP0YIAEkFrIc2naCmXWe+txFmQPJkp+ELJ+KqZFNz6QMZV+vOvgqHGfPR6OAo/JhKjagjxsK5Zn5iCBwjFB98JfIWNOmerHDaMqDZFM5GiikEkPVWhk8i4Q5Udxn4WHk1z5HHV/fiwsRNbBb6pDkkfdvzg1bBGjJmycUxTaLnJ5FjD1+ju60Tijhc0Bw6wzzs6+LijxjqoVxrKxG1DPBgN8B7fo1RESZ7EjCe1gQfsDT5PjyKzxzOEjl2QQq2ObjQFL7ss9DV0rsAhOO8+DOLrLKR7Nr7yBSv2b76mKaEsfQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D/Vi+l0M; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com; envelope-from=julianbraha@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D/Vi+l0M;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com; envelope-from=julianbraha@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com [IPv6:2a00:1450:4864:20::429])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfJs55VFSz3dKS
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 11:43:20 +1100 (AEDT)
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so7895220f8f.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 16:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796172197; x=1796776997; darn=lists.ozlabs.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZrMeLTokZx/+4406euuxnma1+9qjYH/zMwC5RsNeJkk=;
        b=D/Vi+l0M3F1vvdGpLei2xqrUCIB2gOZLcClKC3Y23P7buKIUtsBtUge//Iw8IWnTy3
         P91hWPiCYiiQNWibV6XxHWaJkxqOvwBl1PSfZ7gGTsnlUcLugXsU1zy9XZdPyD1niu4M
         cCzsmlhKn5NODAiIsLuz7M2S1hwh3f1fsyfeRul4VJElGbNZ/sPTYyuzWq8SQffWZOJj
         IZwb21gACuclHg55KQqg7xN8gF5Dqy8HBhC1KA7cwzIXNvKJGdKlF1SrNt1+pE/m4V1Q
         K2Z3l5S3IUORZ8wHXuXlHBkV1tWAiylh5PhH4YHldvUQ5Fmp4clUSi9jjrMs8Z8f1miS
         ojpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172197; x=1796776997;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZrMeLTokZx/+4406euuxnma1+9qjYH/zMwC5RsNeJkk=;
        b=m1xrXtg50vm6mueNaFL+apBBzUhDFBt/jX8LyLTAEEqbDBTWkpSIk3zuXKBrzX2GgR
         m6rxvi59FbqwyBzS7XW+w8I0De0XBGtTEfb/dG/jK99W/XBaj175NkZZgHN0O8fdwJ/k
         tmLbzZaVD5Js5xRzsohSARRoonA1p9WBs2+B4TYAjpPKjAicO4uaBVTm8K+/1F+VrNx9
         9OAf36nhsNspI8RczyY3Bach7GKcYrCURMbQ5zY99Dcfk8LbEFcILlsDD1CtgVaR9FM8
         bZC8whC2eylAn/nwbBAHg874ABfz+5tABNkTDdBG/yfNk5ZqfYEgfTELAeNploYZ5aqi
         6D9A==
X-Forwarded-Encrypted: i=1; AL+hErFB3wdMxe6QQlnUuWn/9LDJ9jAb0xgD27pw596Sk1AD5NgLhfgZcLj5+pQHnKujnd39/TKbqgwkeLyUOuc=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+k6omInwoYjAyJWu3SZ0r9LaBofZGYVy7nXcNNimmxe65fhOsq
	qC2uhvVkFdq8P3ChV2VE4O13vXfTpNuIeS6yeG2U+wKW/rVJY7VE0nxa
X-Gm-Gg: AZFdTZfwHHlkXU9TpxhSUhVe2nnpS6hJhWJ2TJgne/RFJo9aCoV5Z3yfSpkDwkXvqCl
	a8JXSlr1p/lE2RaVBkUIkNGp8a4jklam9qdexXDT0eAa4PXf/xrZVzCf/DdQBgqmM4nihI3m9a7
	eZ+J5SjqI05fQWSWqxnuZoFOuZiqfA4+ri6tr4HqNJSPTnBcp32u2I+4JK/f78BWrxfhnk+0fhU
	uMNYe2LQ857MZlSOIIFYt3T2Z6lZgxH/2doGP5iuLCjEWkJ7+F97FLr6TFhDiEnOQIDCS5O48j4
	LXtK36rzQ6G8f6X4qB5cS91DAxnXA6rzRtZ0XycuR5cCyCyS5nAnz8o4UKmbXGAKNM43RuypsNk
	7ltxFb65LL9XuwPh9FCOX0r0GfeyKbekoxv5MO7QV864zNm9xZg/lIcLrjHsjbt8c2BFVvvtg6A
	C49dyPLMhhm5HL4WboXC0ajAakYYIyOszCxk+JyMw3NAIwd4+u+FusrdEQUW3FZeOGD3RIwtzpt
	FozHawH3GCrLxtlh/6nK7EedNurLLtTuGAit2Drh02wUJGPBLdmwjJVPYSeAPkelCzNvKqsjFnc
	M/fGBDXD9gew/hdpUF/AJ56FenOGezBfI5L6ZfbiI3xRTwLz6rURy2TzJWC2YaYiWyM+RE9Ixmy
	ib9CclQa3SvFonsWTueoy71tpUql2STjrcNkXRA==
X-Received: by 2002:a05:6000:4b1e:b0:4a7:150e:cfe5 with SMTP id ffacd0b85a97d-4abb46bc772mr71036629f8f.42.1796172197077;
        Tue, 01 Dec 2026 16:43:17 -0800 (PST)
Received: from [192.168.0.41] (bl22-190-205.dsl.telepac.pt. [2.83.190.205])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm70707026f8f.56.2026.12.01.16.43.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 16:43:16 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <51046021-fd56-48d4-bc51-25cbcd7a8a0c@gmail.com>
Date: Wed, 2 Dec 2026 00:43:14 +0000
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
User-Agent: Mozilla Thunderbird
Subject: Re: [RESEND PATCH] powerpc/Kconfig: limit the PPC_85xx DATA_SHIFT
 range to STRICT_KERNEL_RWX
To: maddy@linux.ibm.com
Cc: mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
 ritesh.list@gmail.com, sshegde@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <20261201224535.1812143-1-julianbraha@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261201224535.1812143-1-julianbraha@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------ALSTYHyWblTUehtQs0CIGLwK"
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------ALSTYHyWblTUehtQs0CIGLwK
Content-Type: multipart/mixed; boundary="------------mnxk0L0xD0B5xNn0iSC9RBmW";
 protected-headers="v1"; hp="clear"
Message-ID: <51046021-fd56-48d4-bc51-25cbcd7a8a0c@gmail.com>
Date: Wed, 2 Dec 2026 00:43:14 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RESEND PATCH] powerpc/Kconfig: limit the PPC_85xx DATA_SHIFT
 range to STRICT_KERNEL_RWX
To: maddy@linux.ibm.com
Cc: mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
 ritesh.list@gmail.com, sshegde@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <20261201224535.1812143-1-julianbraha@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261201224535.1812143-1-julianbraha@gmail.com>

--------------mnxk0L0xD0B5xNn0iSC9RBmW
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/1/26 22:45, Julian Braha wrote:
> On PPC_85xx, enabling DEBUG_PAGEALLOC without STRICT_KERNEL_RWX activat=
es
> the DATA_SHIFT range of 20..24, but since the PAGE_SHIFT default is
> outside the range (12), kconfig adjusts it to 20, causing 1mb alignment=

> instead of 4kb. However, the larger alignment is only needed for the
> separate kernel permissions provided by STRICT_KERNEL_RWX.
>=20
> Since PPC_85xx uses page poisoning for DEBUG_PAGEALLOC and does not
> support KFENCE, let's restrict this range to STRICT_KERNEL_RWX.
>=20
> This out-of-range default was found by kconfirm, a static analysis tool=

> for Kconfig.
>=20
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---
>  arch/powerpc/Kconfig | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> index c3b6cd655606..09e6027389b2 100644
> --- a/arch/powerpc/Kconfig
> +++ b/arch/powerpc/Kconfig
> @@ -896,7 +896,8 @@ config DATA_SHIFT
>  	default 24 if STRICT_KERNEL_RWX && PPC64
>  	range 17 28 if (STRICT_KERNEL_RWX || DEBUG_PAGEALLOC || KFENCE) && PP=
C_BOOK3S_32
>  	range 14 23 if (STRICT_KERNEL_RWX || DEBUG_PAGEALLOC || KFENCE) && PP=
C_8xx
> -	range 20 24 if (STRICT_KERNEL_RWX || DEBUG_PAGEALLOC || KFENCE) && PP=
C_85xx
> +	range 20 24 if STRICT_KERNEL_RWX && PPC_85xx
> +	range PAGE_SHIFT 24 if !STRICT_KERNEL_RWX && PPC_85xx
>  	default 22 if STRICT_KERNEL_RWX && PPC_BOOK3S_32
>  	default 18 if (DEBUG_PAGEALLOC || KFENCE) && PPC_BOOK3S_32
>  	default 23 if (STRICT_KERNEL_RWX || DEBUG_PAGEALLOC || KFENCE) && PPC=
_8xx && \
> -- 2.56.0
>=20

Sorry all, I accidentally resent v1, instead of v2:
https://lore.kernel.org/all/20261014125553.2280686-1-julianbraha@gmail.co=
m/

- Julian Braha

--------------mnxk0L0xD0B5xNn0iSC9RBmW--

--------------ALSTYHyWblTUehtQs0CIGLwK
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaw9pogUDAAAAAAAKCRDElYPCBXNxIB0s
AP4nh3wi6tvllm6QPkvY/TrZxfpftOx9Rx8JtUK0wK+NpgEAxN3mUkb59uhagOSBdXCJoorAl0Od
U9XdToYObhNDbgc=
=zUBV
-----END PGP SIGNATURE-----

--------------ALSTYHyWblTUehtQs0CIGLwK--

