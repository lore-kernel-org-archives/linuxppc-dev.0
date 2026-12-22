Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7DF606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 12:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlsBHCiL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtvrP5fzNz2ygL;
	Tue, 22 Dec 2026 23:41:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::534" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797943285;
	cv=pass; b=UYlWwZrPLLs3ExwNN17BNprYL6Au7ZaSIzkzffBX2+u0DqDc4bLhE6egkKeUd38uoDZjn3cywjXJAiWdp0JSG/F7KkMv+QAbtx/c3tF37rT61lnBF8wKaU9lF06Ifmqxyl3sUFzJUVwSNfpL6xwMaSB4mdBNceN11DpK8JFgUz7yAESiIwdbby7JAJKpi08m0K8qzhdCz6WbpGApAzOxSeKe16Ws5amcWfdvM5fscV3LFgj+zjM0ZhlLuDC1P7XWWuxuLOU44Q6KQuCd6I07gkhl8Yq5gFoBqknOw2cSfDoxP9pXgVflPbMLXvKvC8itsyZr48JHBV8YwW2qfvMsvA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797943285; c=relaxed/relaxed;
	bh=q889jz6EBaPHwVKuOPCRNVvV65qTI+ZJSTsvBWJq7rM=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=msv9Lyy1RyFdjAj9qOsSx3CFzhM7DYyww1bSyA98mj2oWflvJcYfJ43J1PXJHHHPD1E0zzpc7znYfI3XWnliWp6yc52AhawAzE1jTREj0hc53CsBJ7GLb51P2h9ZiuJ0VcgipnkWn2R9InJAUM/L47o5scrHIFRT3WDmpMLuw2an7k3I0VbwWMzzitnpRrGG4CAh4Vi8pNvEFFPDO9/46HE3NI7SDT2nCbyATsfmYtE87/+V/i9ozakcmyduZD9f31j/rKFAvYU3vczD+TY28y7PnTtrTGgw0vsIWwJwZZyUokBPCsKJArlSG6oVOu2LVKfZ7R30wiPVIDg7TQV34A==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlsBHCiL; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::534; helo=mail-pg1-x534.google.com; envelope-from=shengjiu.wang@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlsBHCiL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::534; helo=mail-pg1-x534.google.com; envelope-from=shengjiu.wang@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x534.google.com (mail-pg1-x534.google.com [IPv6:2607:f8b0:4864:20::534])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtvrN2b2Hz2yCS
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 23:41:23 +1100 (AEDT)
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so384222a12.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 04:41:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797943280; cv=none;
        d=google.com; s=arc-20260327;
        b=OS74LLZAAnIKVzMFnvNRY3XQouDSFzMOR8PIzXGDBBewoOqEyTg6oaVWfPxTlIF+qo
         A0/x2tbFN1LlXARcDgVTUitve3s5d8PVfIRW3HtTMEa2EWZC+NwrxvQy0Q04NrG7B+Xo
         thp8SBRc3yze6aomQbkrMbprKrfH4cc93VABLelE59xBsPLtcNt+zC9kwJKm4HiICPwK
         NAPBYDH3Ch86ZZzw2Agw7A553nD5vAVU0atibCSJJKNG53OM7JJczeeTnFbjCuuQvZIv
         my0Tyt0INWdl7YBUY7rTrdPWVcj+qlolHsGo8chGaz1JNDYHaZ2VqCqnh8kC6w9KWHyo
         GM1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q889jz6EBaPHwVKuOPCRNVvV65qTI+ZJSTsvBWJq7rM=;
        fh=g6ioaHsWwfQsdyJK6igwPJiiYqOfr0TdnSkfB/7Dto0=;
        b=JN8SPKkpy7fZu83CkFzHH8b55kZl2NpTloKYNSB27rjvdnvwE0jxpYzuXE9v42XxLN
         mJLphvIoQNRNt0nIH9HzwpxKR43bpbgP9kbktTjQU+mxNcnx1Q0iMwRkV8pssKhgE78X
         agXt2ld5eLQAkSz9Ixqg/jYw30G+9tm88tJgL4PbFwTzb67fIRYKKBlriSTy8ZEwqPdJ
         Ut66S+/8TIYoXwSmM2jPTbciE8o1hJW196yOaBzToW8sBfk3wxxQ92+6aFp28MF2aOGf
         RRt6FDv1FBydZ5qxX/sTtF+sCRCBU0oT7ULNpUvA4D352aho/7fou4Rdhu1hy8Bghe/U
         QXZg==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943280; x=1798548080; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q889jz6EBaPHwVKuOPCRNVvV65qTI+ZJSTsvBWJq7rM=;
        b=GlsBHCiLAQLbrsPkx3He6eAcoWx9b+bL7mHUghgT91Z3VLdYR6O9uDev8oJmJsMzNR
         Tc0mats7NpE3U/kBP5OVpAQMrwTcTDZ2eZLKso+do5HVel66ZYkk1KbxcQ/e+qFL2vDv
         enu49vw9tnDxYc4k3lSmZnlPAj7ZvtvmVR/NIIX98wqXDebDO+Dm5vPLLRg4lo0BiI9z
         Tic+oPDjCAFysiIL4uz+C7CDAJrJwmgnxnuFEV6xfenN7bFGERHM8sOKdCZ118ZeWwUr
         gNxp9utLTlMR9k/TN060AsRgsH8gcNNqYB4E3OlEw15e+ylNn2BFQ/TR+P9+xCEewN+q
         hNew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943280; x=1798548080;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q889jz6EBaPHwVKuOPCRNVvV65qTI+ZJSTsvBWJq7rM=;
        b=IZZ02EpKJy5pQ/gEkK0Q1y8m20bLLis+hq9Ut5LUJXZW/1S1TN6JRewcF6yAWnWzh+
         ce9UZKahqL7/wPIINyBxTpQsUmncqNZ9QrbDGOctK5StWXp9077CnF1t9hDN8wMwPNrT
         zjjR0hvRX7a+bxb173cOiDpBsjnZ2I+aJYmzJb++T88O9x0SYwRPztMaiXFw8XdfbkYY
         4zaA4XtPdADMxI85WeNQSAzHJoNhDiq7gpBBdxlmbTN+mztrkcvWgpMTakyaiDLmtDkB
         LKZgwQums847x5y9SYLk+xngtWlMcI92wt0TI8x9xC1HndxVTZqdoqQFjZVvwKgMXiU2
         dkRw==
X-Forwarded-Encrypted: i=1; AL+hErH6TUG17HZiP8mump2vsWEuzsVJ4CZ8+RXZUcRy1Nx41zcUShoKcWILbHbEm8LXXi6jbevWA+Dqr43aWBU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEGBgGysB4NOsXhkx7U2OUAeEybQkpr7TB38273xTy+/gjBYmiq
	QUNXVCj1NiLKIjAsbGgm1enCt7qVQdW15zOAVFlJRnewxljTC+l9jJZLkt4gtCQAmms4rNu3cwm
	MJa3voBwbjKkFdd73U40xHxjShawmsHQ=
X-Gm-Gg: AZFdTZevn9SSQD0aTUqbzikidwm+JvxrVJwrI0JsW108WB4d9VM+O5LhQYq3pRvvFAV
	to5EnhukaaeyEf0J2fzU6VGaVah1VwA2ZRQwFl4OS0iJMhqT6W+aJg/Pf0j5hT9lYVXH4vo6e8L
	xqR05T4UWtHK82ujEM79J5rvO+yjcr7zTDF7yj28Ejd/ez6jCS8ToYNJsiEC26iw3cfom6xIl7l
	j+qB4kB+UeuRmNMTYjWBC0vpT0e0jf+eo+UOBqKJ7T8z+96oAn0HuEU3BC7bc5UitTnRw6iCOJd
	YQfTxkHK0O9+6h64QvmAKyLn4/+geYF2ISRtx7Occ4cnQGNaRf18OyVXZAGAlqoXdFi8p8L0XdJ
	1z2hgjsIdSfPrZtkg89fT5KFDd1NYEPrhJ8ohqYeFGhnSxiRjJEUVu7HF/5XJcVhGo7hwaNSonu
	v2Gi8Z
X-Received: by 2002:a17:90b:3852:b0:3b8:ba9b:d4ce with SMTP id
 98e67ed59e1d1-3bbbbbcae9amr1600119a91.58.1797943280282; Tue, 22 Dec 2026
 04:41:20 -0800 (PST)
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
References: <20261222091136.3683034-1-shengjiu.wang@oss.nxp.com>
In-Reply-To: <20261222091136.3683034-1-shengjiu.wang@oss.nxp.com>
From: Shengjiu Wang <shengjiu.wang@gmail.com>
Date: Tue, 22 Dec 2026 20:40:55 +0800
X-Gm-Features: Aa3M54qWwqOKOmpIBScVcWSwoJiugpgMpzMF3n_kj2mjaNVgtVF0z5VepV7pQbM
Message-ID: <CAA+D8AOGTTTc4gg6yyBaiFWiFCVmzKNu8X7HSK1rnQfPUgLCgQ@mail.gmail.com>
Subject: Re: [PATCH] ASoC: fsl_asrc_dma: Unwind partial cyclic DMA setup
To: shengjiu.wang@oss.nxp.com
Cc: Xiubo Li <Xiubo.Lee@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
	Nicolin Chen <nicoleotsuka@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Varka Bhadram <varkabhadram@gmail.com>, linux-sound@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, Shengjiu Wang <shengjiu.wang@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 5:10=E2=80=AFPM <shengjiu.wang@oss.nxp.com> wrote:
>
> From: Shengjiu Wang <shengjiu.wang@nxp.com>
>
> The Front-End cyclic descriptor is submitted before the Back-End
> descriptor is prepared. If Back-End preparation fails, the Front-End
> descriptor remains queued and a later retry can issue it. ASoC does
> not call STOP on the component whose START failed, so the component
> must unwind its own partial setup.
>
> Check both submission results and clear the stored descriptor pointers
> after submission. Cancel queued work with dmaengine_terminate_async()
> because trigger callbacks may run in atomic context.
>
> A direct START retry can bypass both prepare and sync_stop. Mark DMA
> cleanup pending when unwinding partial setup and reject restart triggers
> with -EBUSY until prepare or sync_stop synchronizes the channels.
> Preserve the original setup error on the failed trigger.

Received comments from Sashiko.  I will address them, then send another ver=
sion.

Best regards
Shengjiu Wang
>
> Fixes: 3117bb3109dc ("ASoC: fsl_asrc: Add ASRC ASoC CPU DAI and platform =
drivers")
> Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
> ---
>  sound/soc/fsl/fsl_asrc_common.h |  2 ++
>  sound/soc/fsl/fsl_asrc_dma.c    | 43 ++++++++++++++++++++++++++++++---
>  2 files changed, 42 insertions(+), 3 deletions(-)
>
> diff --git a/sound/soc/fsl/fsl_asrc_common.h b/sound/soc/fsl/fsl_asrc_com=
mon.h
> index 4e6b00cb5d63..d2be859c1ef0 100644
> --- a/sound/soc/fsl/fsl_asrc_common.h
> +++ b/sound/soc/fsl/fsl_asrc_common.h
> @@ -53,6 +53,7 @@ struct fsl_asrc_m2m_cap {
>   * @dma_data: private dma data
>   * @pos: hardware pointer position
>   * @req_dma_chan: flag to release dev_to_dev chan
> + * @dma_cleanup_pending: partial cyclic setup needs DMA synchronization
>   * @dma_params: DMA parameters for transmit/receive channel
>   * @private: pair private area
>   * @complete: dma task complete
> @@ -76,6 +77,7 @@ struct fsl_asrc_pair {
>         struct imx_dma_data dma_data;
>         unsigned int pos;
>         bool req_dma_chan;
> +       bool dma_cleanup_pending;
>
>         struct snd_dmaengine_dai_dma_data dma_params;
>
> diff --git a/sound/soc/fsl/fsl_asrc_dma.c b/sound/soc/fsl/fsl_asrc_dma.c
> index 6e53f4c5af28..d01a6d195625 100644
> --- a/sound/soc/fsl/fsl_asrc_dma.c
> +++ b/sound/soc/fsl/fsl_asrc_dma.c
> @@ -60,6 +60,7 @@ static int fsl_asrc_dma_prepare_and_submit(struct snd_p=
cm_substream *substream,
>         struct fsl_asrc_pair *pair =3D runtime->private_data;
>         struct device *dev =3D component->dev;
>         unsigned long flags =3D DMA_CTRL_ACK;
> +       int ret;
>
>         /* Prepare and submit Front-End DMA channel */
>         if (!substream->runtime->no_period_wakeup)
> @@ -78,19 +79,34 @@ static int fsl_asrc_dma_prepare_and_submit(struct snd=
_pcm_substream *substream,
>
>         dmaengine_desc_set_callback(pair->desc[!dir], fsl_asrc_dma_comple=
te, NULL, substream);
>
> -       dmaengine_submit(pair->desc[!dir]);
> +       ret =3D dma_submit_error(dmaengine_submit(pair->desc[!dir]));
> +       pair->desc[!dir] =3D NULL;
> +       if (ret)
> +               goto terminate_fe;
>
>         /* Prepare and submit Back-End DMA channel */
>         pair->desc[dir] =3D dmaengine_prep_dma_cyclic(
>                         pair->dma_chan[dir], 0xffff, 64, 64, DMA_DEV_TO_D=
EV, 0);
>         if (!pair->desc[dir]) {
>                 dev_err(dev, "failed to prepare slave DMA for Back-End\n"=
);
> -               return -ENOMEM;
> +               ret =3D -ENOMEM;
> +               goto terminate_fe;
>         }
>
> -       dmaengine_submit(pair->desc[dir]);
> +       ret =3D dma_submit_error(dmaengine_submit(pair->desc[dir]));
> +       pair->desc[dir] =3D NULL;
> +       if (ret) {
> +               dmaengine_terminate_async(pair->dma_chan[dir]);
> +               goto terminate_fe;
> +       }
>
>         return 0;
> +
> +terminate_fe:
> +       /* Trigger callbacks may run in atomic context. */
> +       dmaengine_terminate_async(pair->dma_chan[!dir]);
> +       WRITE_ONCE(pair->dma_cleanup_pending, true);
> +       return ret;
>  }
>
>  static int fsl_asrc_dma_trigger(struct snd_soc_component *component,
> @@ -104,6 +120,9 @@ static int fsl_asrc_dma_trigger(struct snd_soc_compon=
ent *component,
>         case SNDRV_PCM_TRIGGER_START:
>         case SNDRV_PCM_TRIGGER_RESUME:
>         case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
> +               if (READ_ONCE(pair->dma_cleanup_pending))
> +                       return -EBUSY;
> +
>                 ret =3D fsl_asrc_dma_prepare_and_submit(substream, compon=
ent);
>                 if (ret)
>                         return ret;
> @@ -123,6 +142,21 @@ static int fsl_asrc_dma_trigger(struct snd_soc_compo=
nent *component,
>         return 0;
>  }
>
> +static int fsl_asrc_dma_sync_stop(struct snd_soc_component *component,
> +                                 struct snd_pcm_substream *substream)
> +{
> +       struct fsl_asrc_pair *pair =3D substream->runtime->private_data;
> +
> +       if (pair->dma_chan[IN])
> +               dmaengine_synchronize(pair->dma_chan[IN]);
> +       if (pair->dma_chan[OUT])
> +               dmaengine_synchronize(pair->dma_chan[OUT]);
> +
> +       WRITE_ONCE(pair->dma_cleanup_pending, false);
> +
> +       return 0;
> +}
> +
>  static void fsl_asrc_dma_release_chans(struct fsl_asrc_pair *pair, u8 di=
r)
>  {
>         if (pair->dma_chan[!dir])
> @@ -554,6 +588,9 @@ struct snd_soc_component_driver fsl_asrc_component =
=3D {
>         .hw_params      =3D fsl_asrc_dma_hw_params,
>         .hw_free        =3D fsl_asrc_dma_hw_free,
>         .trigger        =3D fsl_asrc_dma_trigger,
> +       /* Also synchronize partial setup after a failed trigger. */
> +       .prepare        =3D fsl_asrc_dma_sync_stop,
> +       .sync_stop      =3D fsl_asrc_dma_sync_stop,
>         .open           =3D fsl_asrc_dma_startup,
>         .close          =3D fsl_asrc_dma_shutdown,
>         .pointer        =3D fsl_asrc_dma_pcm_pointer,
> --
> 2.34.1
>

