Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C4E606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 06:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KyNn5JT9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkms71Jjsz2y7W;
	Wed, 09 Dec 2026 17:58:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::1032" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796799531;
	cv=pass; b=oM/cFfQOZO2U/b8kKKkrA9esctNlQTpxLiWx7qi8eMdv6y547dtpfW2gBjSg1Ea6OwMPKV22eo9IXpthPs+h/ms6LygxRcwNrYEnvyAbZ7A6qtPwPO/xpw9HqEwiRVK8uQeAmKym5jiXmvJo0vlT1mWMBB3scAiJMUh1j/xtxiPyjIeSZtEmKx8dSMPJbp11FowMciyjRNQXEkr4T6uIrFYGKSdxdur3bUyMUdVdKOmyfPEVOWkVBXwaDplw34944zSDmJMiRvH8I7FlARCjN81qgAYS2DmzV4Jg9XiCsKhQUHvaPRWJoA4N4rU9m69kaCZwQ/7fdfRgh9K5VcgR+g==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796799531; c=relaxed/relaxed;
	bh=zezHnrGloGKcVq59SPJ5XR2cQsrFPq4axSSF2TtAaow=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=LBJx1pBS0miI2DMIrqsXz7nz9mzxj01f/tucnatXaeE3xaJN7nyU2vmWgsysqiIVxZZzSeH6o5iA/xjbSp2ehnjk+r9L21rYVBBZCZSMVbQc28IJjuSF+ZWYwBeCyHTElX0PSY77ok/e3VPSD1PGESZQJe206KC7eiygD6THeD7OI3qOcbLtrmrJRyq51gAF7syZ+h1hcpAC0HGeFyER23TipSzKAChVmaAW/D3iHZ7pbHgvTKc2Rp0Zh4M1XoyXZCVDZ8TeFF59MtiyvajTCe7B5kJ28EtWRv3Ko+lwWSdhT9E1PiqZXZtkSIaVv1YRB4JGPHYF5jT6JDFy3VOCWw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KyNn5JT9; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1032; helo=mail-pj1-x1032.google.com; envelope-from=shengjiu.wang@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KyNn5JT9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1032; helo=mail-pj1-x1032.google.com; envelope-from=shengjiu.wang@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1032.google.com (mail-pj1-x1032.google.com [IPv6:2607:f8b0:4864:20::1032])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkms558gNz2xyj
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 17:58:49 +1100 (AEDT)
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b877050391so188712a91.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 22:58:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796799527; cv=none;
        d=google.com; s=arc-20260327;
        b=YnBSwPJhqiStycdzj0OZlk3Yl1qw/0qsqmDnFVyDBVlSiXkHdJ3gaJz6gxaMV2zTIX
         h+iXZLmXfMo4G5N+E8DHvot/gxsr2uYFiG9Ym6xUhs7WOqB1utMjRVblNQGl34kisZAz
         MCGTW+2BtFmFbEBFWvONEBric1RqNVyjqtZFRFU2fT1sekUOJYiE88d6BupD2QTLCmpZ
         ufpIyioNpSv5pQFVRgbAUCv/xY37ZCsxaXfcfivGcmhc6VKun0ychFOAivWQwuv3TpsT
         rKdJ3L+yguaMWhVhhXvSHI/OXWO6zY10i9sM/OS2TlQp4Rk7nnYcdIpM+4g3pCziY4ct
         kj+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zezHnrGloGKcVq59SPJ5XR2cQsrFPq4axSSF2TtAaow=;
        fh=bNvLXfGm9mxp16uwjXzXKfFB0/hXZ2ealS4eGq2KAjY=;
        b=GhhRLJWq5LDWinkPouPOQ7k79krk/Xo8Ki/5AGS1fQVwNEUzjroKjw9oF1LNhPQzeN
         jYTHznP36oQll87YWc5af6LP1Pcqwty8y3jRpowBvDsaST38XgFp7aK/TAIph55w9n/d
         fZXKID50sGx/cbeMNmJSk5GPYCRlidcY05tVZV4dZpyTvYL6vav5iJ3OUVXVjDcWr8T4
         JC/TN50zYT88Inu9QVXsitDwt38n5rYEBc2bMIM85rnCsqxetuSvRL4K5vTJxY1slqmR
         WYuSgCK24RVKsANoyTRINRjMtczvZcZlVndSm4dSCgB8qHm35BwCXtUkQKXy3/kkVkHz
         QmFQ==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796799527; x=1797404327; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zezHnrGloGKcVq59SPJ5XR2cQsrFPq4axSSF2TtAaow=;
        b=KyNn5JT9ZAtX4LBFEG69Q8O4fBhFPmz37og9rdSjV8jeZLv3J4HzTEHUN5RQxA7rQG
         0RkKKIQmZtZ4M/Wk1j9AKjKv+xHSad6tKTeojFWUzwPYXKxNXXT3bdAFqvakOSR+Xh+e
         OlnGx9FHHBC0RDJv4mmSxHSitDFiBNGq9QCk/ZVpbHs9tvS+ouB4O1/QErnHQ3T5Oa19
         fFdCGM5w3HGgfaBjh7+fC97pUvLT9gXx2bbuRkj8YTNekfKVfd+YIbHooMr9rybXdLJ4
         hGikIP+mI9YSinAI5s7qHhgkm0N1i6Eud9KdsWAmxGvoTjX7t0Ejqm/puTIe2UNRkKYt
         tUqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799527; x=1797404327;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zezHnrGloGKcVq59SPJ5XR2cQsrFPq4axSSF2TtAaow=;
        b=ZjD5Z6H6Yn36x6xkl1NQUrYgz+X0D3kMuheGrpiuPPWj0lS+HOqiRIRFYWjdnUmCo5
         cVdGy5OnM8Tl06xYSSYaFGKJZ3CB1c8+E3VhkbaCe3ANzvGoXKYTyLzNDGULPYtLDg3l
         zgqWBuOAw9xGr/TeBTp3XQUs45Z3hhm2d79kcNAsdd2rJl1kozg04v/1epXa3T9tZDdh
         B6EO6MQrqS3gk8Y6L5npX5sB2GeyDFJKuyT4zyD2PChkGReFne+vud44Zl6V29DlVY8z
         WenfDEjMnoZvw98obimYy+M1xrRQcXm26REsNDPWth0fwzb8dsVKzK1N0psKv0lbH9mp
         g9hA==
X-Forwarded-Encrypted: i=1; AL+hErFUQaCnnbmR7YlDzeVNmRTBtMlT9PFfZ8ktv570mA79lEh+XVV+atgSmzxoR4yENJDlQSjB6+cX5+3wn8c=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEG7VJU283amExQ+l9NEp2AmxUJDWvNCd4IeK2aSCVGtK5PLVBF
	HcVEMm63fFD40FePYCEVv5LOae0cBAHwGANmaM0mbOX72gbb/dxC+vyQVRctbVY+w4HF7KLp65p
	Vg/9z3BQC8UcRvzP5pRwD6NBRVfOEgr8=
X-Gm-Gg: AZFdTZeVV7Od3aObqf7ozXENk0wKmpa858yfQOASCpuFxdo0WTbkyuw3NRnX/LpiRyx
	RGGKFI6bEkaC7OmZnwU9CmY3IlfJFzbstz0tj3ku0nUCvJkoOYKB7EHNH+k9qbTFvJmuUhnXH0T
	ErgGeN3fCHIrK54em8i3OZXKOP4Uu05cutETWiSzBhNUkOd94ngTytZKu42z7bn3+fZIeIaQzsS
	gs15sNYhF+gKyeBwffmBW+Q91X7IiR5TF4GheENDVgA5PfbnEfiuP46dSlm6Yk4ivT0/jbzcoN5
	LQG5KWAj6ppb3TWm8f0dou0xRqI1cCJO073MBiRqsv32IJPqtIrtFN0rkssTKNE/efz6mU6cdku
	27ryxZ8h5ctjYW7cgM0q/EsDR4Y5pAH2Xu+RN
X-Received: by 2002:a17:90b:570d:b0:3ae:3e9b:5265 with SMTP id
 98e67ed59e1d1-3b86f371769mr1413143a91.26.1796799527061; Tue, 08 Dec 2026
 22:58:47 -0800 (PST)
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
References: <20261207114322.491638-1-phucduc.bui@gmail.com> <20261207114322.491638-2-phucduc.bui@gmail.com>
In-Reply-To: <20261207114322.491638-2-phucduc.bui@gmail.com>
From: Shengjiu Wang <shengjiu.wang@gmail.com>
Date: Wed, 9 Dec 2026 14:58:26 +0800
X-Gm-Features: Aa3M54q8W-BnUPJcq9pafAN2s9ufLdl9S5BNrCnzW3hcsV8tgVatW-Ua451JyPc
Message-ID: <CAA+D8AOA5gk2RhHQ+-S6VQGcxb4HptaOZa=ybwvoVUY4+N9QQA@mail.gmail.com>
Subject: Re: [PATCH 1/2] ASoC: fsl: fsl_aud2htx: Use devm_pm_runtime_enable()
To: phucduc.bui@gmail.com
Cc: Mark Brown <broonie@kernel.org>, Shengjiu Wang <shengjiu.wang@nxp.com>, 
	Xiubo Li <Xiubo.Lee@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Fabio Estevam <festevam@gmail.com>, 
	Nicolin Chen <nicoleotsuka@gmail.com>, linux-sound@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 7:43=E2=80=AFPM <phucduc.bui@gmail.com> wrote:
>
> From: bui duc phuc <phucduc.bui@gmail.com>
>
> Replace pm_runtime_enable() with devm_pm_runtime_enable()
> and remove the redundant remove callback.
>
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

Reviewed-by: Shengjiu Wang <shengjiu.wang@gmail.com>

Best regards
Shengjiu Wang
> ---
>  sound/soc/fsl/fsl_aud2htx.c | 24 ++++++------------------
>  1 file changed, 6 insertions(+), 18 deletions(-)
>
> diff --git a/sound/soc/fsl/fsl_aud2htx.c b/sound/soc/fsl/fsl_aud2htx.c
> index 06b25ced91bc..fee8da3f3582 100644
> --- a/sound/soc/fsl/fsl_aud2htx.c
> +++ b/sound/soc/fsl/fsl_aud2htx.c
> @@ -228,7 +228,9 @@ static int fsl_aud2htx_probe(struct platform_device *=
pdev)
>         aud2htx->dma_params_tx.addr =3D res->start + AUD2HTX_WR;
>
>         platform_set_drvdata(pdev, aud2htx);
> -       pm_runtime_enable(&pdev->dev);
> +       ret =3D devm_pm_runtime_enable(&pdev->dev);
> +       if (ret)
> +               return ret;
>
>         regcache_cache_only(aud2htx->regmap, true);
>
> @@ -239,25 +241,12 @@ static int fsl_aud2htx_probe(struct platform_device=
 *pdev)
>         ret =3D devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
>         if (ret) {
>                 dev_err(&pdev->dev, "failed to pcm register\n");
> -               pm_runtime_disable(&pdev->dev);
>                 return ret;
>         }
>
> -       ret =3D devm_snd_soc_register_component(&pdev->dev,
> -                                             &fsl_aud2htx_component,
> -                                             &fsl_aud2htx_dai, 1);
> -       if (ret) {
> -               dev_err(&pdev->dev, "failed to register ASoC DAI\n");
> -               pm_runtime_disable(&pdev->dev);
> -               return ret;
> -       }
> -
> -       return ret;
> -}
> -
> -static void fsl_aud2htx_remove(struct platform_device *pdev)
> -{
> -       pm_runtime_disable(&pdev->dev);
> +       return devm_snd_soc_register_component(&pdev->dev,
> +                                              &fsl_aud2htx_component,
> +                                              &fsl_aud2htx_dai, 1);
>  }
>
>  static int fsl_aud2htx_runtime_suspend(struct device *dev)
> @@ -294,7 +283,6 @@ static const struct dev_pm_ops fsl_aud2htx_pm_ops =3D=
 {
>
>  static struct platform_driver fsl_aud2htx_driver =3D {
>         .probe =3D fsl_aud2htx_probe,
> -       .remove =3D fsl_aud2htx_remove,
>         .driver =3D {
>                 .name =3D "fsl-aud2htx",
>                 .pm =3D pm_ptr(&fsl_aud2htx_pm_ops),
> --
> 2.43.0
>

