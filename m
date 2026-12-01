Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B52606A320
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 02:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uKgKSTNO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdksk2JdNz2xGg;
	Tue, 01 Dec 2026 13:11:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::1032" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796091114;
	cv=pass; b=CcQ+CiNbyQ+dZ9VuFlcQeYqz+7XkKSFZsW7tVs8hR9Nu/CCFOCMnoEUXIfyKifIGRrwSXTfKW10/I2AfhgDdDQtprXom7tZJWU8gTVOGL0WII3T504V89KXf3r1nFnXf9cU9TaAPTy83C4BwyG1sQo5igrLy9OoDCxD1yyag1apxX9lV5x/lwV1tH2GdH09LlE79v/r7SzKOVvKmhpqAkEzLRkogBnlb3LzSIMuwBZdxvj8cSI9i9bbh8vaxL62Wzhkswprry/EyfSIy7b7AHskRcGd3ibGpPMPKFAAUEtlgNCR9aborUoVj3M73TlV320X28cWmE0vAQXZ9tY2wwg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796091114; c=relaxed/relaxed;
	bh=Mt6LaLcHJ+7HJT7dwlBRU2nZNyOpqCJp1BsGYOf/ebc=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=jLP89bI6m49r3xqv5zuTLF+yoKQFlasujFfqgS+JHvS7Lj9T1pQ2wnJb6mIbiIyKDOwj6GR547x0WzX9p+bL0uzQeVXl6czvGWbQWrwKaejx4SfIqh0gYR80STbFfryGf9c36Ms/rfNp/41+EipH/oYChxHilfkCpOKM76nGaIyqsY8FwV3lI34a0R8qk41DGVAv1YaP/ZtGyDXI4qER1feAfLlU0zXI6E+qIawzYhvqM0oask1VeiFN05NVepINbTs/wgE5q7g/pe0o0x5tZ63FJtVRpnvSIUc4IoONuM21tFfyNP0mJBhp6+UyRGNmqXI/tmXUtbyaDHJosOG8/Q==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uKgKSTNO; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1032; helo=mail-pj1-x1032.google.com; envelope-from=shengjiu.wang@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uKgKSTNO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1032; helo=mail-pj1-x1032.google.com; envelope-from=shengjiu.wang@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1032.google.com (mail-pj1-x1032.google.com [IPv6:2607:f8b0:4864:20::1032])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdksj1vJwz2x9N
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 13:11:52 +1100 (AEDT)
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so276303a91.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 18:11:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796091109; cv=none;
        d=google.com; s=arc-20260327;
        b=qQ7S4lHEo0TUsf3IAdz9a5Tf81PIItAD9TR9I9zxMe/YX+7CZ7ve9xR4n+Xe86Q93r
         G0DQ6nB6c3BQlHzg2RWov2Vv31Xge+Xkd1QppO4+WNoE6XkuCFd4lnGbc6/0Cwcsi9zW
         WMd3XPSUjUAVklzNx4TgqvLx/P4EoE0yS9nmDVEP1b/67dZjAjik11Jn2IADB4SeI2hc
         AgHjum4nsIu8/yAVCOODYTK08RapjzFGXOijU65R7rotCM3defzsIwYRDHV97PF8Ghos
         29fI1Lz5evBGTYajzdEZ36BM/BnTT6Wk0XJmiBZ87yPv4kSlLgGEHp4OGzWla+o5sU+u
         oeVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Mt6LaLcHJ+7HJT7dwlBRU2nZNyOpqCJp1BsGYOf/ebc=;
        fh=BUB81AVR0ptKgheC8tSz9QSpp2kOXprRMVQOBs52dNo=;
        b=Z3JqtECb9kADFObmKwC+rUIcDQ3Jfa+Vws5YVY78h5jV1kHGN2R7tMB+Re/a0FGgbr
         Y4y39YOU4X2c89B5UvxDmCS+I6MQn2qnrpEda5PNJ+iXroxPEIBHb5MFWtP4jQ9ptHul
         SNtSxcvS+72KeQwPhTtX9k8BFvLHyDNmZVw8I1QwEC1vU9xSdjeiL7/ykkJ6crw9BHqs
         yMWR5y9YezH4LH2AdC+0Fv0If6BavC36FHiuDzW8hXshJ3eTBclZc9YjgnD3Hk+i7tXs
         x5cEbvcYDYRZ2s43r+7gjZousO8GXRi7vWkIjnTPt7r/HQlDeJXlYJlqZSbblekUTWvB
         yz2w==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796091109; x=1796695909; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mt6LaLcHJ+7HJT7dwlBRU2nZNyOpqCJp1BsGYOf/ebc=;
        b=uKgKSTNOqL0O0ziaGF6217Jfe63wocIpkv1EP3jS/MIdGXv1pNy7t2MP4mTHAWM89U
         ucUGxMN7XwCe23cbdCCtbuhbsrPwQ8tTEoE//hsug5d/loGeqWQRUe/pgcPK//cty/8g
         S6mDokvhwCr3ShHBnBt0oiGYF2VCl6JG+QBirYn4yJcK5Y2hy9VyJmRbViV5YHL1o2yM
         yuKLock4QETSHfBYjmQ1PAlfhHBWD4iAVQ5/s/CBfqYyFkhzzlR5/hkDe7TXgTje6wyS
         sjhgLxtQAI3Ddx3j67u0f3j709dD4WTn0Ulu7dIqR9z1rKZ8P8etUvIA6AZcwS9qO255
         zWug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091109; x=1796695909;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mt6LaLcHJ+7HJT7dwlBRU2nZNyOpqCJp1BsGYOf/ebc=;
        b=rLVGpjWQpneD19M0G052zmF75uc3kW2xS+5Me9F4Rs6gfkiWMHOkVq6R1/NVZtka4r
         9xrGQ9oyM63m+aUk9S8RGXV9trZ+UZz6+tkceTAQaCSmvZbFH5i1b7hFK5zTXuJNyXmw
         iTt15yGwKg2SABXnJmmQlcrRZGu4pUszkKFNs0kOuh4Xvu3yDGQoMA+2vrZa0YYmU6/H
         4DybtsIPQQQni6BzQiZk4QS+x+bzCAR1k/kW7eIq2fqRPUXuIMPaBJMMSEFfHve8oiSN
         1lb4O3nepBCRcs9mg72XB11JZ0NIet8x8P361lBPn98Jr0IqJpzZ1Ca5PUUDeCVJcXPp
         p+uw==
X-Forwarded-Encrypted: i=1; AL+hErHKdhGMfo97r+BzJZSwfyRdozjRdwaAbFdDQLglF2g/Fs65G9j1yARVihtQuZ4Nw3Zi3+9RDi96I6ADGsU=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8OykEjCFhQj5dc/JdVPQuMXkSAg3gVVRXWqpidRXV2BAbR/mUp
	vSp9PC9WdnTN+3WznOss8GMbsDNQO0jI03PGj/bGZCmfdBVhjBmjbas6QthbzTvsNYtxEhB9lhu
	kHfa7XzXDIA/9JUAm+zJ55HBX4z+TYcY=
X-Gm-Gg: AZFdTZfUnxd103Y9s1Ew1hzF+ThGIWhnVxH6lkMkmiTHclyp5Kh0q9/SWwHB+tQu9ZN
	WFGLeDZfAtA1d5192qmwZkpfFadIHdnqTqPym48j+JzNuF9p3dgmHqyBJA6kEOl/ZCZ2+2sRb9B
	f/A0eSTzqfpyWN8hM1By9FeSRknFNeYIMJBYKtFyi8ii93IhB0Scwx8MGY9Y2lurmrPWfaiZgVC
	RvhIefPlviu9wKnzC9p8K5AgiCvahi5DfXQVL3boA9eeK91VcF8r1GBPk1gcf5BWnx//T5PjwiM
	6oEmqV51Q0q9UQFY1Tuqpzd+LvbsULsGwdaKsR5YHY308kL6j3bxucRX4uyUqweFWw8YWT6kKMg
	chRhckRKJLhAeSbMmWCDLGOGTipkaipSMh2XNCUQJa0TFHk+oxkjgD4AMrA==
X-Received: by 2002:a17:90b:3e48:b0:3ab:55de:e089 with SMTP id
 98e67ed59e1d1-3b40a611fbfmr27037191a91.40.1796091109008; Mon, 30 Nov 2026
 18:11:49 -0800 (PST)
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
References: <20261130184125.1824415-1-manuelebnerli@mailbox.org>
In-Reply-To: <20261130184125.1824415-1-manuelebnerli@mailbox.org>
From: Shengjiu Wang <shengjiu.wang@gmail.com>
Date: Tue, 1 Dec 2026 10:11:30 +0800
X-Gm-Features: Aa3M54rqA5DKpEoDHm-t78vXiO-Vt5FwBaykW_KVXZMUZom4aZUfB40jLX978fk
Message-ID: <CAA+D8AMAuBQjbyLWxroEP39AEN0uiDyn63AoE+Njm6P5QNd2Ew@mail.gmail.com>
Subject: Re: [PATCH] ASoC: fsl_aud2htx: Fix kernel-doc
To: Manuel Ebner <manuelebnerli@mailbox.org>
Cc: Xiubo Li <Xiubo.Lee@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
	Nicolin Chen <nicoleotsuka@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 2:41=E2=80=AFAM Manuel Ebner <manuelebnerli@mailbox.=
org> wrote:
>
> Add 'struct' to kernel-doc, fixing:
>   $ ./scripts/kernel-doc --none sound/soc/fsl/fsl_aud2htx.h
>   Warning: sound/soc/fsl/fsl_aud2htx.h:58 cannot understand function prot=
otype: 'struct fsl_aud2htx'
>
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>

Reviewed-by: Shengjiu Wang <shengjiu.wang@gmail.com>

Best regards
Whengjiu Wang
> ---
>  sound/soc/fsl/fsl_aud2htx.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/sound/soc/fsl/fsl_aud2htx.h b/sound/soc/fsl/fsl_aud2htx.h
> index cf292e3ccc..51e48ae603 100644
> --- a/sound/soc/fsl/fsl_aud2htx.h
> +++ b/sound/soc/fsl/fsl_aud2htx.h
> @@ -48,7 +48,7 @@
>  #define AUD2HTX_MAXBURST         0x10
>
>  /**
> - * fsl_aud2htx: AUD2HTX private data
> + * struct fsl_aud2htx: AUD2HTX private data
>   *
>   * @pdev: platform device pointer
>   * @regmap: regmap handler
> --
> 2.56.0
>

