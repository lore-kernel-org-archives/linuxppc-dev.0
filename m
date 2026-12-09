Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE72B606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 06:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvJ7ksB0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkmsd4VNvz2y7W;
	Wed, 09 Dec 2026 17:59:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::42a" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796799557;
	cv=pass; b=QAupD7Pe3F41ZElGhjd1v4+tybckyjX9SdRNpZVxBhoQPTGQd4UqGIXpqLyd247egi1HGQIk+xLcll+LKm6PhwTP2QlJNaMhWsnEAGn6p5yxXMJQPe55gsHcKh9iuh49kfTte7EaxfgGUGdQqFhoZ0yUYt5l6o9oY2D6UGHYzHip5TP5Se8ObJjM934wVxWMIgRXa6+AamHPgf7TqRrFWnuAG4SqkzvAUdOGXbfBmhA47cOqwCK6xVxokPnr/+0QXyes0NYhvGjG+xY/v2cV11gE0sk3MtIZhOjMZ02ZxwKdf6rC36AcqcDItQbSbcb6l7A5PSBkTAl3D4gK45UZUQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796799557; c=relaxed/relaxed;
	bh=ad3SqE+jxvdSdr3dzLL9+PWkPCwnh25an+IiazjHEr4=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=QspODRwg64Y1DWpjOXOCoIcEV9pdCmZW6IfR3f0zRpyE5pE43p4bsJ10V0whcI/TZ910mUdIzG/qm/JHUk52izwRmmE8xxi+VEjHiFHOGD+IAfIXrgGh6u+4Xf27mfLJc3aCKLMfvUnZi23UFPjboaj8HnSRIDmMRUYxoCOEsNJHenS9K3+LwTd1t6xJjlV6SnRrbVZvT2qggfdao8WLZm5pVUyWu7CYgns3LP/HWCEiqZpezXj7bGMzimMA/2Gt3ppZN+BLAG3yt/QIA+gY0oeKmw3dKdCgkqBkLJyezbM5plpdt+bgzb+rnh2HK4Pqb1KhqGtPu+rTbXX2igiIgg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvJ7ksB0; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::42a; helo=mail-pf1-x42a.google.com; envelope-from=shengjiu.wang@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvJ7ksB0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::42a; helo=mail-pf1-x42a.google.com; envelope-from=shengjiu.wang@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42a.google.com (mail-pf1-x42a.google.com [IPv6:2607:f8b0:4864:20::42a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkmsd00GMz2xyj
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 17:59:16 +1100 (AEDT)
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8e2e3488d2cso223162b3a.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 22:59:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796799555; cv=none;
        d=google.com; s=arc-20260327;
        b=AYpw3CMCG+uH+PYBjftbe5vl+u2EaLBYwFhQrvree1+ANZuuyB4pqsLO8SEoByOBV7
         kAss/VDMSXUsr+E4fAhxSDrW5ajFd9qQV1+LSxuZmtsJPDCULzGKmsr7mQXvhm2xHBzs
         yYeWOc0+qV3arF6I0rIVcaGbAa8YGQF2ZQWQ1z5JzEL0ZDb4EalW+LfCekd5IT235bd+
         mowM+zvfVujy5KuBPEV35SsX/uqWMczLcmmnJmguVZm6BPKt+Y5w3mM01EyN5r4PSPSg
         SPveWBQAJCJmv80AT1CbuWuboZuKKQlcp1nO+rMD7wD/ZFWy37f8EjxrZQHEJ1UTt2L5
         4g4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ad3SqE+jxvdSdr3dzLL9+PWkPCwnh25an+IiazjHEr4=;
        fh=y7IxfY+C8FXeh39+OZP2HTbfqkkHXtPgmdNRXy0ZSdQ=;
        b=VJC7AilB+YBipUqqgNd3RkBIbo7qdEhm6sCnWD0LtJVupJ3A2EdwAEdCx0Tq2lcfxl
         vQJmXgYWCue+1Y5lWc1hZ46A/aQd3ywAKB+qHGE5NrR1p7x+D2LVrxxKEryuSJA5RGRG
         e27oGcBBx+2aqoqUSKWYehoR5hHMUR+5YWBBaYO8w3gbJHfOGL11bdjKllvs8ETZnq6e
         VF8kBt/p8aAucsYzlKTO7ZWp9Laniwwdp2CX8cLKdPROcgrQHh6kBKdefxyr7SH1tZvO
         dgBwL/zCyuXqxj0jRYQ2UNmQTf1szrqzDRxzmBRy67TVeTrqO4xK3RrWrAURF7ETGu9v
         1jRA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796799555; x=1797404355; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ad3SqE+jxvdSdr3dzLL9+PWkPCwnh25an+IiazjHEr4=;
        b=DvJ7ksB0weKjYalUvJfkCMWtEu0tM8i0Hn0DlGYaQbpdiLOnYtSl1Ryx3k2rqzymRB
         BABAJv9n72Pdtcoz4qc4PN9zBWoiJuWToDVQedbLLLUa3o10RyXg8bc+sGmDRkSC1WmN
         /YM8lv7oc/lVHVn9hxDVG/TC2Mvnmrx45WJpb7r2l5Qf2mOB2RzyFdfXeS2CRIVAzTxX
         dcddp9c2+AmigWiy6iIKSZfDW/gdkNmr76zvdXn7NIFA9PBMCtDBAfrKEvC5ZOsQxage
         WzKHHE7DaDrpdLUL4rPXlfE21SCcMjOLjKIHLkXQfBM6ZVeoBo0vXeuJLu/UdbDg1ZUH
         KTfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799555; x=1797404355;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ad3SqE+jxvdSdr3dzLL9+PWkPCwnh25an+IiazjHEr4=;
        b=0jmkbOX7fwQmYD6Mc6b86NzQ+ocNo+kgYPr/+c+OmLxQYA28vBbrvB3ygUXUjrPLgK
         yNj2KyglThRKlib7rq88UJSjr1xJzxXfolZMPkqzpEkCeCl5hp72nvuwxPz/+HPsOBPq
         EeUtrqHX/PzqRV9+2WO20ADlF1dp8FnvVNkd2B2ZKPQwgqItjaFKo3V9JU0WEheRI0OB
         hPMwoFP7DUX30lk25rea5QRUgHsJjkWlUDz/n69TXGxj0CT/kzfOR+KELdS8nu4fDzWh
         OfH+IzDhPU2/S4jmu7dddNqQIV8DHwQmly9eMUu0mV1L7Wi70Thaivhb/pykrBcRGQOJ
         8hAw==
X-Forwarded-Encrypted: i=1; AL+hErERk4pN3NP2K5+KS6GFJU8mysKLx6AmrbeelkMrVK26Y1XyEOfyZBaZ5FNAtnh3IPuYzc74ewysXdY+W/8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEizt4tX4tCvFb7mG6vuQCFNnZ85u5HvXE0n2rit3Mt+rlT3z/V
	eEwhmFNl+RUAcPpKW4REuE8J60X49l0j8vp3dWADbF/ebPkgn73+uMG9ttoalzVTFTLDiKbo8bz
	9AOjPHkXaZarnszno/xmt6i5Bnhy+X8Q=
X-Gm-Gg: AZFdTZdYuC1j83WJku/S7AxBPYSveV4I71DC7jQ4PaexGeEH1ruDcXxIellLrnQS562
	4JO3XcLNSF5xmHkAQGDGjTuo2NNFpHlxMF4BY1I614/yym4CNuQ4NyrYRNimZ2ENrIx+y3zpNvM
	9WC6/RUhQkhjIwSolYZfWFHzZqS6vsRQaThuxoIyM5CTPPi5VP7zjsIQFHkn0gTgto4JvKmfvsh
	3Twm0xZseQfN9fSUqDS0c9FQ20Sw55b8GwFCZLlsJgkGRTLZxDO6RThtUmFYkmmAFedJ2xeAvja
	gCFBeHV3IJFiiZBzWnNorQ6oT6/r/10cuLmEcYF30EeFHK0gYwVPqtIJz2emBE41lHNJs1fYOxw
	iU7l9DhCYCc7CwxXalkI5B6V5rsPfBV1OhsIZ
X-Received: by 2002:a17:90b:4ad1:b0:3ac:9772:8da3 with SMTP id
 98e67ed59e1d1-3b86f32deaemr2242580a91.31.1796799554701; Tue, 08 Dec 2026
 22:59:14 -0800 (PST)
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
References: <20261207114322.491638-1-phucduc.bui@gmail.com> <20261207114322.491638-3-phucduc.bui@gmail.com>
In-Reply-To: <20261207114322.491638-3-phucduc.bui@gmail.com>
From: Shengjiu Wang <shengjiu.wang@gmail.com>
Date: Wed, 9 Dec 2026 14:58:54 +0800
X-Gm-Features: Aa3M54o_2IJXwj1dy893FQSQUrltM4fYKjnhJmuf1E7AUXFXxl0O-xyBLIgtETU
Message-ID: <CAA+D8AM9Ph++eQsvhmw7n-Y5CHvRakbvLbP+05idE8iYEpTe5w@mail.gmail.com>
Subject: Re: [PATCH 2/2] ASoC: fsl: aud2htx: Simplify probe error handling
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
> Remove redundant error logging for devm_request_irq()
> and use dev_err_probe() for devm_clk_get() to avoid
> unnecessary messages on -EPROBE_DEFER.
>
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

Reviewed-by: Shengjiu Wang <shengjiu.wang@gmail.com>

Best regards
Shengjiu Wang
> ---
>  sound/soc/fsl/fsl_aud2htx.c | 11 ++++-------
>  1 file changed, 4 insertions(+), 7 deletions(-)
>
> diff --git a/sound/soc/fsl/fsl_aud2htx.c b/sound/soc/fsl/fsl_aud2htx.c
> index fee8da3f3582..b12bebf2f105 100644
> --- a/sound/soc/fsl/fsl_aud2htx.c
> +++ b/sound/soc/fsl/fsl_aud2htx.c
> @@ -212,16 +212,13 @@ static int fsl_aud2htx_probe(struct platform_device=
 *pdev)
>
>         ret =3D devm_request_irq(&pdev->dev, irq, fsl_aud2htx_isr, 0,
>                                dev_name(&pdev->dev), aud2htx);
> -       if (ret) {
> -               dev_err(&pdev->dev, "failed to claim irq %u: %d\n", irq, =
ret);
> +       if (ret)
>                 return ret;
> -       }
>
>         aud2htx->bus_clk =3D devm_clk_get(&pdev->dev, "bus");
> -       if (IS_ERR(aud2htx->bus_clk)) {
> -               dev_err(&pdev->dev, "failed to get mem clock\n");
> -               return PTR_ERR(aud2htx->bus_clk);
> -       }
> +       if (IS_ERR(aud2htx->bus_clk))
> +               return dev_err_probe(&pdev->dev, PTR_ERR(aud2htx->bus_clk=
),
> +                                    "failed to get bus clock\n");
>
>         aud2htx->dma_params_tx.chan_name =3D "tx";
>         aud2htx->dma_params_tx.maxburst =3D AUD2HTX_MAXBURST;
> --
> 2.43.0
>

