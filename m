Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69420606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 03:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0b1icUGj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfzxr3JQzz3cF4;
	Thu, 03 Dec 2026 14:04:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::631" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796267088;
	cv=pass; b=j1186ehbbmYW7vAqPr+yaFaKskehGAS5Uf8PxWOAqZNxy2NWKEoUr4Rnbqi1N68MCU7Y/qzc96Ue4B1Q16oFLG2a3Hq39X04+V/aGqu7koJ6i2K5K8P3Rz0EpiBJoQqBb01mXAD5X1pVpBQVaMvsW8zUF/eP5Ja/5H7jn4qsDhIeP9NbBU7fEvf6MNZOozf5wnqLdlFUT2/HSM5HOe3qs+ISTkz4gavS6BuiIrq4Fg8D2rG6XLv1UPVF6hqmhyTLJCOVb5vDJwxgbdfi5OWK4y0Dphdtp6Wn1FDg8AAkwCXc+uMF3Ni5xit/T2X7Lh2nBrUTPG/SMBOvJa3zjSsNIA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796267088; c=relaxed/relaxed;
	bh=AvHtlxKvbgUBNqn9fd9RXXuRyyANBsX4ZSzUxApe04w=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=UIX5v8viRlyYCgH7EvstQGoobW6aJtv7vEhdkn0xRv60AknH5GzrtqAR03QWnxgBrCuBKzSpM7FJXGfH3cMltxGvjNgoHvZovEXsK5EmfnXn2JKTtw0dswrTNHRo/BmqYznGwq63JSeZmnSoOc6/FT9hgXaiX5j7f1ydVz4iYvPksR33be70aQkCxQ7qYPNN7EzRpuiyUjaNO20rPDMP60XdL+hZeUc4zk9ySMPBDd82oi4ssb00VWEx50PzOsWD5BPe/cdFvX0VSAueIxOsD6ImFxgl4OKRG3rYevdshykBTsIz5RkqRq51qvy75lofHXdoehOmE1yU6nj8MtLPRg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0b1icUGj; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=shengjiu.wang@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0b1icUGj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=shengjiu.wang@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com [IPv6:2607:f8b0:4864:20::631])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfzxp5PJ0z3c03
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 14:04:46 +1100 (AEDT)
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f0426a65e0so78062435ad.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 19:04:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796267084; cv=none;
        d=google.com; s=arc-20260327;
        b=gabuJKFL6RHFNzCSpOlSjmERUi3WugOsCGiVFpivYuV3TP9v6fkvy2NRmksKH356oe
         TIpJ13LPUWY5r4KpIhEas0wSbmGGpLFjgwDV37aTKYLpciaa4g+mFYwKkiGlbv75Owdv
         0PwJ5yiFFH+WOrp1guRjjISBbbLDm8/B+sr8ECHod+RYinN8ZTNhHTKVGR2jUT1Ay3rf
         xDEmMg9dDo2mpxFDRLOIzYC5r/7/4khKhYtJMQ5oWSPeYDZ65Y1+BDa0yAAB6Fk0+qOy
         0VcUyRnwNUtq1Ack9aRAXjzNDhuubwgIhDIeMegXGzJ9FergrVB5+pMNIfnrDnJDSeR7
         BLcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AvHtlxKvbgUBNqn9fd9RXXuRyyANBsX4ZSzUxApe04w=;
        fh=QcXklyUjpnwDIMTZSbNahcqIYI60uke0ZrrhgomjsCI=;
        b=DxiQ4liWHyqK6iBD6vCqUTQam/pNJyGx4SFa4W02Szve25XgnFONbulYKBvIFKquwx
         G7+kBvJ9nyo/Vsw6VtnOdmJOg1hmwdwegpjf6r0y2kXHJyXHeUVFrzT5YYwk9686w7vn
         79SUYhKQfvqMUt1fV+y9DRTkK4ctaaPvXb7IbwUGXr36JmCFE37JZUsgNtdcHaa4PdHC
         WU/t+FdWN2J+Yw/wH1/CabyhGRRH0lVKqablwmEPTHlgg8SnfNjQdcSQDYt07ycZdjaB
         d25B7zfeJG/9ZN6ggGpWpVeCd74GMpiIK+wAwYp28D/Ty7H3C5RU2WTkIHk/PMzyR58F
         RrBg==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796267084; x=1796871884; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AvHtlxKvbgUBNqn9fd9RXXuRyyANBsX4ZSzUxApe04w=;
        b=0b1icUGji68R0MrQw7C7QCN3kD8WadHNeMJdOFQbE6Kw2lhHKXBMtg7f6ItE9Beucn
         0uGEAH2AP8QCpJqAM/L9nTAFHNlvg6m8rw0WgTCq6xboz3ntWpMTgEUGWVtt6FwXDgHL
         RN+fR+OEQN0n9rk2CvwWBYsRBuNtMJ7Xj2BnqunU3bFaPbmnWPAhsGkM3NE99ISaHvFQ
         kY62Zznyk5K0bhdZZoQylwOPuiyIqrSWxqdjSFGdY+niwlMUe5WvFyb2tkhs5FTGrcwC
         7KrHKVNupNnNqkj3zlgDZV4TpBsPz5iL1LSSzoV6Ppnt3MUuPeMAICfXPU+9xg7KTJGy
         ejbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796267084; x=1796871884;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AvHtlxKvbgUBNqn9fd9RXXuRyyANBsX4ZSzUxApe04w=;
        b=N7ffPYhhPHbAdHx+yqPoOc+tRmrI6k7C98pRrAHp+BuVNvcbXkbDTyd9v9oxCoBE9W
         6aB95lJF1Bxblzscy+rWbKjf7LuYBTQ2t9XphXC1Zpne5E8EDpVAnPqSVZGtNxIeBkDT
         hdNo/r3n0r550mzbfv2btepKaZc3roMT1MUXw6OuK6ZvKL05fmc2772tZIDS+6Fs+rOo
         S/EJE8A7HnjmgVWJpinKnaRBqugYMGT/qHdVzBJC/yFZc1FEyRdcq9J9cfq03JR0xCXO
         JvNZKMBROXlhU1IczqgJiVmkd/mHEBJn3L8X9v5Xa2VIR5fgr6EZsEPtev7rR0h33gsl
         56nw==
X-Forwarded-Encrypted: i=1; AL+hErGU1r6DmWa6ButhoOBPdgEY5wDf8W5sDrh2Am383XyZk6/O565p6AMmaS+mlqLXZdKDeqJTq64KFJ2yMHo=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+WdzY0MeVIHVZkYouTc3TPMl9bL9j6QIUTBPQC7RKf7ToPcuJt
	ChCUCks8+V0Jv23GfMJForCQfi/nBSqxaflT8RBbZ+0Xd7MR9qwbEa2oupILu1xq5E5Aaqw0him
	NAHSRU9bWPS978Z/DZqi2g5IfRrKFg+s=
X-Gm-Gg: AZFdTZdL4JdXz17z4ZNcPmIWzz/mQqlz+j0TdO3RNltgtVd+qlMMto3RhV/U8Z/0lMK
	4xIAj9yz58VbevB4nQR2DUdiDVmT31cClheNnarsglnEiyzcBGaVa5tq6e+nyB0J8TlqHmJ9KOl
	FvZAzuoaeZ8E8jOOus+MJWHzEazn0vnrnIQvMu+K8e0Vpen9z3RdwN2HQeA6LeaQHdVqhbPqWMg
	gbMwy2uyuPc8+XzYRkvbVmeRPFqS7XfQQknpeWZtF+/E6hiQmrTw0+45cw17mqokvarA5aF65bU
	Z+JbanHZX8XU8UCgiMTB2gvLWm2OU6YKim/DEPiYw0Gkrg9sqV7IcAj3VpknS19pydNTERJLIPL
	vtyj1wzBSECvGnQ3ycTLIT2Em5LPBkBKBF2//
X-Received: by 2002:a17:902:e847:b0:2ed:294c:2b9c with SMTP id
 d9443c01a7336-2f03f242559mr370488905ad.51.1796267083686; Wed, 02 Dec 2026
 19:04:43 -0800 (PST)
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
References: <20261201143357.2034973-1-sammiee5311@gmail.com>
In-Reply-To: <20261201143357.2034973-1-sammiee5311@gmail.com>
From: Shengjiu Wang <shengjiu.wang@gmail.com>
Date: Thu, 3 Dec 2026 11:04:21 +0800
X-Gm-Features: Aa3M54pRVVMINyjjlDzzqtJv65bLnS80K3TSmIoKCKFjTK7f7PUpbsZVXSibTEE
Message-ID: <CAA+D8APW5qY6z3tNw35xxJasrYnsOH8LJfWoUmTBT54_M2HinQ@mail.gmail.com>
Subject: Re: [PATCH] ASoC: fsl_easrc: Set firmware_loaded only after a
 successful resume
To: HyeongJun An <sammiee5311@gmail.com>
Cc: broonie@kernel.org, Xiubo.Lee@gmail.com, festevam@gmail.com, 
	nicoleotsuka@gmail.com, lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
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

On Tue, Dec 1, 2026 at 10:34=E2=80=AFPM HyeongJun An <sammiee5311@gmail.com=
> wrote:
>
> The fsl_easrc_runtime_resume() sets firmware_loaded before it requests
> the firmware, and leaves it set when the request fails. The next resume
> then returns early without the firmware, and a down-sampling hw_params
> reads the NULL firmware_hdr.
>
> A failed resume is retried since commit eef1d74bf88f ("PM: runtime:
> Only set runtime_error on suspend callback failures"), so this now
> happens on an i.MX8MP board without the firmware file. The KernelCI
> kselftest-alsa runs on imx8mp-evk hit it in pcm-test:
>
>   Internal error: Oops: 0000000096000004 [#1]  SMP
>   pc : fsl_easrc_config_context+0x6ac/0xa70 [snd_soc_fsl_easrc]
>   Call trace:
>    fsl_easrc_config_context+0x6ac/0xa70 [snd_soc_fsl_easrc] (P)
>    fsl_easrc_hw_params+0xdc/0x1e0 [snd_soc_fsl_easrc]
>
> Set the flag only once the firmware is loaded and the coefficients are
> written, so a failed resume is tried again in full.
>
> Fixes: 955ac624058f ("ASoC: fsl_easrc: Add EASRC ASoC CPU DAI drivers")
> Signed-off-by: HyeongJun An <sammiee5311@gmail.com>

Reviewed-by: Shengjiu Wang <shengjiu.wang@gmail.com>

Best regards
Shengjiu Wang
> ---
> The crash shows in four kselftest-alsa runs on imx8mp-evk in the LAVA
> lab, for example https://lava.sirena.org.uk/scheduler/job/300907
> Each time one open of the EASRC PCM fails with -ENOENT and the next
> one crashes in hw_params. With this patch every open fails instead.
>
> Built for arm64. Not tested on hardware.
>
> Prepared with Claude Code (Claude Opus 5.5).
>
>  sound/soc/fsl/fsl_easrc.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
> index b7a429170794f..1765e46ba5a47 100644
> --- a/sound/soc/fsl/fsl_easrc.c
> +++ b/sound/soc/fsl/fsl_easrc.c
> @@ -2386,7 +2386,6 @@ static int fsl_easrc_runtime_resume(struct device *=
dev)
>         scoped_guard(spinlock_irqsave, &easrc->lock) {
>                 if (easrc_priv->firmware_loaded)
>                         return 0;
> -               easrc_priv->firmware_loaded =3D 1;
>         }
>
>         ret =3D fsl_easrc_get_firmware(easrc);
> @@ -2435,6 +2434,9 @@ static int fsl_easrc_runtime_resume(struct device *=
dev)
>                         goto disable_mem_clk;
>         }
>
> +       scoped_guard(spinlock_irqsave, &easrc->lock)
> +               easrc_priv->firmware_loaded =3D 1;
> +
>         return 0;
>  disable_mem_clk:
>         clk_disable_unprepare(easrc->mem_clk);
> --
> 2.43.0
>

