Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED676606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 05:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZp107Pd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt6hP3zLcz2ybQ;
	Mon, 21 Dec 2026 16:46:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::62f" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797832005;
	cv=pass; b=BQvQw/UuoDYQwLm89lQ7WzVqUfGeZXef83Ax6czEf5CuRRWhdsf109aRNK/bGZLF6GUuC/BYfRcZzgsokydqnMe5M9FwT87/okzMaDxOcEpDkNdhWVRRLmlY+0hZ91lZB6IYULZE3ysfAUgnd6MABXhY4AoKkl8LrGYXJ3Y5zZugWjn4G3b7JYE2jMCz2cX8J2h62QWpK9Y+cQTIrwkonosoRha8zGjSC3kR6z418kzRtLBbZBP4A/Gc/pZsZyKXUzaaykpibL9LBQ/wmLuGCXWCV5TMqoqHQq2pBdpUUv6bK4FvBMbx7+TsLGR5Twkbuum4dFPj4MbT+NymCMmQWA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797832005; c=relaxed/relaxed;
	bh=5P76ZWR2DR2CoJw8ScFkxQgMXGSzwKcsN+xqVnV65Pg=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=XxBaU9fI1hjBNrfUWi7F3XzguFg6h1nx9uVI2HOFQR1hWgt9S+uOCjb9ypX5D9zspvBiYoe79QKy2AgYhPyAuqi4OGoJN7tTUfkFTwtf/QxYbiFS5jAq+jlc/csQcQEzlJHBoyf2s6hBMvpcRtB0YMqhgwMSgq0Sjy++/0vVVGkOCuKoyr0XPsEZO79jBWsVls3TYzUNh68thuYha8eSUlTtea01UaOBqODZA3x65OCUteOVve9vT69ExvXY/0E51KIIgppeXv8evn8S6emsUReCwHg+zKEDdwuWEnZQiR1ZvmBTqJQVAVzwudubYhrRtziaMaqGaskVyYL8XBlapg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZp107Pd; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62f; helo=mail-pl1-x62f.google.com; envelope-from=shengjiu.wang@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZp107Pd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::62f; helo=mail-pl1-x62f.google.com; envelope-from=shengjiu.wang@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62f.google.com (mail-pl1-x62f.google.com [IPv6:2607:f8b0:4864:20::62f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jt6hN0H9Xz2yST
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 16:46:43 +1100 (AEDT)
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f720af013eso4148295ad.2
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 21:46:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797832001; cv=none;
        d=google.com; s=arc-20260327;
        b=HaqLFQnaDj9csy17heIe3qU/0FtFpmPQ/uTja5uIrkKREJPzKrUkislD3W4gNht5Dm
         id0WR/PJ8Ol4XRaMVltZicyowEPVo729iaVvaUs4UQ5b1LStmxXk0lvIac6TtbZV/0J8
         hm6SK9isZEWU7c2DmkMVfocaegSitGrplkwxZHd17CUFgGUerDmYJE1GoZhv9SxSSjq/
         cpFgGbQzf8m0Vsczkg9up8HrgkXKYXqF3KKkjWMcOEhVPjdfIGajdDLxX5tDbtSCyBI2
         HVesrC2yd+MO+t1MMIA1VxaJuzJheO73EmuX5npb55m3KSSkuz19ipOKrmdJd1YLBX7Q
         NKVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5P76ZWR2DR2CoJw8ScFkxQgMXGSzwKcsN+xqVnV65Pg=;
        fh=ioWyaIZutB23AltEQ9xUZ/SvYiaBxv9dIOaQyluFzaI=;
        b=RaLrhqEtLWbFxeklFYJN4bmtvm49M6pK1iWmyYrPL+xPweuZrF+P2G3fuOX8sZ1gg8
         /Ju2l81/kvDQuDb2QpBj6AZWiDPcpRiJxXkMeO3V5sJ4TBidSFe0+ieLHLR1q7kpl1SI
         NzNKK1Y0ZCydQvQJCKO/OJhEeFvIu8gMDbIZIZygew3ad5fFuE85PQ/W8n/VHKbK5Zz1
         FLRvZUA0htRxgHQJWZZ+OdIhCvidiW98w2vZwVWG/hTDsQ8F9I0RVgvWWVZMqyA5hxGc
         qyUXtyTApvfJGGCpX6Q5vSqKlRXZfq8+y4P2NO6YImsLIIDkY1FuPp/7KFzzbxUKN1PG
         dy5A==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832001; x=1798436801; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5P76ZWR2DR2CoJw8ScFkxQgMXGSzwKcsN+xqVnV65Pg=;
        b=KZp107PdJNUK1jLHbgxh3RvKfk4IxZiXIhNA086Q4OJUZ91YN6fNh3M17IIZo17Np5
         sUgsXsotWl/mR1mM9tT3bmJMqUKnwZv2Z6ovgJ01bmCEoh9Y8avx+RP+wQvifbbosaFy
         E8e6iVVvm+qAmXs0jDYWMzONL2HaeUTfJG4BOk++okfBXprVZt/fQDTuWzF+3wIl0/EB
         5FYgwQsgUn4+OVjWSkBER7ULLGMuy7V94gTCZC3pOPagL7r0vEqQ4etxGZ9tlChnt/N6
         Di94w/Wj93PBfNxn91Fxp3HK6+JNDlEvaThwiWflXAG2S0QlzHk//nm0hdFHA2Y5k+ul
         Vu/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832001; x=1798436801;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5P76ZWR2DR2CoJw8ScFkxQgMXGSzwKcsN+xqVnV65Pg=;
        b=fNdjMqTtIfsvV4yb5EZM4ig1wRAmGOKwY99LTJs08F4TdAsUIFJCCxj5FHeZeaRUNw
         sH4b17xlDGv0xcOOx0tvhH7avhc2Jw5LdA1oMjwwtxsjWI6YGAnYxu1QaYJkTGdFayPb
         HQ1FYD07uQQcwDHwDOa9b5hI1u4c+tTnZH3kJXqAOGfDso+8s2sWy9mvyHGcWu33g1Nj
         GcF9gTxl2QuzXJHh4KDV487Sw64sJwyPK1EJdcmljyofwkAFjq8/8UU73W/zk7K//sWP
         XKgq4DqzzTXvUT3hkTTs29uJ44LU1zNjYOY3CzwQw21d47/lwyRIzVnNnZd8tLc/6WC6
         2TJA==
X-Forwarded-Encrypted: i=1; AL+hErFL56NQPhF/AMZ7/9sE1k8ZaV3d7+JZ5AeE0NY6cwuBpl/QRL+oAvBEpge8+q2N7Q9PyjUFdFo3AmsM5c0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFlmW7aumXH4ok1fQA3SzdftybTNzalPbWsaD9nRPt63MK1W9CR
	PhXp/hraFfjtORcVD2M3kXTeKyiqWwI+TkQFHAIArzAk9iKWfhHR4qCBhjdsTc2B5J9Pr4s2/iJ
	bFYNThxDzkaJAszcIzftN6+vtR1pUX5c=
X-Gm-Gg: AZFdTZfElIGrenu4SjqDilm9CIFsW/CrjPp+ychEEWyJVC/Nfv3jTC0aEi61Q6muUmb
	TSIBZcYeOkynIqPyasakQiXn1Ux4n7XA288xegPdjGh2pwCbj1EOcFmjbQRr61yLF6INsa9ggFg
	G47GhNd2hAi1MFX3ux7acOxcU4diDsVb54CNqSDflo6yeI62mvLz0gdI9nrZuzdA4m2w/CdLb9f
	ddwNUwHaklUWVXYr+E1nAIEhTfs/oo7+8Je80o7AQiBydSIqIprdl2nWC3S0brWQTR51Qu2/sIy
	y93z9kQ7tNMusnQ2jY6bnupVU3IprIUxAYLOBLu8XFKjP0lY2kbEFmWM7rg7jK3ozSgNFawZrKm
	owYZjZs7Dyn56+UChbYTS5NyJsofOCe8luxBllxpyS5J0FrngFFZLElUn+A==
X-Received: by 2002:a17:903:1b67:b0:2f5:5ae0:e98b with SMTP id
 d9443c01a7336-2f58cfc673bmr42599645ad.58.1797832001487; Sun, 20 Dec 2026
 21:46:41 -0800 (PST)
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
References: <20261218103217.3394647-1-shengjiu.wang@oss.nxp.com>
In-Reply-To: <20261218103217.3394647-1-shengjiu.wang@oss.nxp.com>
From: Shengjiu Wang <shengjiu.wang@gmail.com>
Date: Mon, 21 Dec 2026 13:46:19 +0800
X-Gm-Features: Aa3M54q4DxLNdqzQwK7sy7zdq54buXdfGoARDLVFVz9OMbFddrPHPzkZzhqmMUs
Message-ID: <CAA+D8AO5i0GGOLHu+zYHSGxGSACY9Ug51Ko7MUsYyF_+eTzdiQ@mail.gmail.com>
Subject: Re: [PATCH] ASoC: fsl-asoc-card: Exclude S20_3LE for S/PDIF
To: shengjiu.wang@oss.nxp.com
Cc: Xiubo Li <Xiubo.Lee@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
	Nicolin Chen <nicoleotsuka@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	Shengjiu Wang <shengjiu.wang@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 6:32=E2=80=AFPM <shengjiu.wang@oss.nxp.com> wrote:
>
> From: Shengjiu Wang <shengjiu.wang@nxp.com>
>
> SDMA advertises three-byte transfers because scripts such as
> mcu_2_app and mcu_2_shp support them. The mcu_2_spdif transmit
> script rejects the three-byte descriptor command used for S20_3LE,
> so playback can underrun and trigger cyclic DMA channel restarts.
>
> Exclude S20_3LE during PCM format negotiation for S/PDIF cards.
> This does not affect eDMA-backed S/PDIF, whose CPU DAI already
> limits playback to S24_LE. The eDMA driver does not advertise
> three-byte transfer widths.

I'd like to drop this patch. According to Sashiko's comments the better
place should be in the sdma driver. will send another commit for that.

Best regards
Shengjiu Wang
>
> Fixes: fa7d8ea56c58 ("ASoC: fsl-asoc-card: exclude S20_3LE format for WM8=
960/WM8962 + SAI")
> Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
> ---
>  sound/soc/fsl/fsl-asoc-card.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/sound/soc/fsl/fsl-asoc-card.c b/sound/soc/fsl/fsl-asoc-card.=
c
> index e0153dbc0b17..93f8f7c49688 100644
> --- a/sound/soc/fsl/fsl-asoc-card.c
> +++ b/sound/soc/fsl/fsl-asoc-card.c
> @@ -598,6 +598,8 @@ static int fsl_asoc_card_spdif_init(struct device_nod=
e *codec_np[],
>                 return -EINVAL;
>         }
>
> +       priv->exclude_format =3D priv->pdata->exclude_format;
> +
>         priv->dai_link[0].playback_only =3D true;
>         priv->dai_link[0].capture_only =3D true;
>
> @@ -853,6 +855,7 @@ static const struct fsl_asoc_card_pdata fsl_asoc_wm89=
04_pdata =3D {
>  static const struct fsl_asoc_card_pdata fsl_asoc_spdif_pdata =3D {
>         .codec_dai_name =3D "spdif",
>         .dai_fmt        =3D DAI_FMT_BASE,
> +       .exclude_format =3D SNDRV_PCM_FMTBIT_S20_3LE,
>         .probe_init     =3D fsl_asoc_card_spdif_init,
>  };
>
> --
> 2.34.1
>

