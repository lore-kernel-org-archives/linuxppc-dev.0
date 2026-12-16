Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5F4606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 05:08:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stNBV22K
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq2504zTWz3cJ9;
	Wed, 16 Dec 2026 16:08:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::631" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797397732;
	cv=pass; b=leC0bQC/GqOu+86zYie++Y8s2RQm255d6E08zdnWSvgfgojlw3Kow4EytFEjJXAWT5di0l+av9RUWM0nQXjd7V8Ct2ynG1ltgjbCGA1cFkoewkVlejNspQVZxA3pyVzkG3N+2LYN6hCiEFoltftE+ipVNCAiaGswZCTU7UkKlDoElvwgUrES3Khsbr1nVI6lzl753WR9X1KpzoGVz9SVZUaDKK9xSWN2KN2F47EGwOWjXV62i26s9vuBiyGKzoOmiasTwutwfd431eLs1N/SOOCILsNbftdDYuNfjwic8IAW0TrSXnhywA+/wqIT4tne0jS+CrZ7op2ewEmE4kh9aA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797397732; c=relaxed/relaxed;
	bh=HZ2n8ha5d1F0VUxK29h4IREGy62uR4MfqhuSccD8T8Y=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=KlajuArswfZ35Tw4hUPiGq2+ifoAeCZmlFKmDrRj9ynLSemfVfN61Ju6EPKjqwc63OpsmGURrxrIa91+7ykr1PEoankrlmiG5Vc4ZKHIx4GpOkF5eLchA4TYG5TYP5p3djjpQiUGfF7qv8BoNT3fForlzLyx6urWIskSchOaWdHKagsjXPqSITcA8KeMxG9GKEjziFW+lRRdEwxbQaUELQnYSIumVOfOjUqM46dRtWfVD0H4sp4fklTY81lxvZnJksKVwfNVLI1qpHElS7oSWoDewQ5F3v8BveNbI1woytOWQOOddPPPO8bXad9uzZMkEfJe3rMa65fWubHrTwaaOw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stNBV22K; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stNBV22K;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com [IPv6:2607:f8b0:4864:20::631])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq24z3Btcz30DK
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 16:08:51 +1100 (AEDT)
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f045b921caso9618215ad.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 21:08:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797397729; cv=none;
        d=google.com; s=arc-20260327;
        b=byPZq6i/VBPOVR8VOp4ChWPuFpLcgpmqMczhQ+WsW7MuZV6lPi98vo63uCPyPeR2E/
         vZI9OEL/dNxsPKdLOKolzMaSUIlyYI2aL/+TP74cSZxtA7hAUAM5x40/Yu7/3VbKKTUl
         2sk96b0LsqrRG1TVCqYvsinJ0Xhh0r2g0yItxpl/P2JTNWbDIoroqBli01wB0da7F5z6
         lyFdBWekt609/3T7HCv20S8G2AMBuaRdEe8O0bTbYD0+7rCiZTSJXt5Mmrr9SZL5fMVG
         EsSpFeM0yh/CBOfV+BS+UfLSnQuRJBF0lUKfhdz2S1YVxv7PmHIG4X8vETr8o8Y7hoBt
         Er2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HZ2n8ha5d1F0VUxK29h4IREGy62uR4MfqhuSccD8T8Y=;
        fh=YrIc03PMKFqCpRXUCUbPqYOVP+EiJQ8HXMh95rSLmmk=;
        b=pJe6rJz579O8Ymf+1qP/1+F7rrqEpBQlZlDToc9hV5JpwwV8k04Mx7/MT5t3H7eLl2
         +KhkMq2BH5zm50pA9tlX58kDbWusIv5Fxp4e1fe1L0qBKy7MjAG/AduXRJVLfJ7mBeFu
         qHA/lxPrUhYEab3HN8pEd6xWRnB/l2wtbI6HGWCVKls2HJvD9dq1pqnvaYLh9qvQo+zo
         DBgBe1ja8E//ZGSIHLxk6fTyT5qZA0vgyknK+dtgjZBo3fUt2KLp3f8N8kqmDUjdL3Ut
         4IefZSy8YxjgAMxHb1BT3N7F86arztj9chQwEiEobKyoDepgry67smOLFlh31rVocHnT
         H8zA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397729; x=1798002529; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HZ2n8ha5d1F0VUxK29h4IREGy62uR4MfqhuSccD8T8Y=;
        b=stNBV22KmjwGQIAQeppwAIGHgvss/3moYT4dR4H4Rerb0sy5g1P7wBJxgPh6J5Xa5f
         CjDh4PQNKFwwUJaZwrK+hcPcM0xtAdCZAwTGXC2xFEr++qIQUQnbriO/vsnsgAQAf1Vp
         5GAXKGKnCZJlnWZPzYgfTVDnMlNZQUhRu1ODdaJbiMmI171Tz6l56uyvDXjkZvXtexEi
         zlyONwj6AxVnsYEzPRTaL9lbT0WuRZ7nnFh6KsYW1z60C/o+q204TY5RvavUxRNVYFlu
         gox/h84ntSK4dGSU9rZpF01MpqH9/RqWDWGQyZe8oSYKuc/ITc09oOP/4upaywcVoEAB
         L5WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397729; x=1798002529;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HZ2n8ha5d1F0VUxK29h4IREGy62uR4MfqhuSccD8T8Y=;
        b=GPinFGZ6nSRCMyrrKej3Xp0/UKYYz6Hhcm2vtCbWRzyyJEjmW6OClFaz1gEi4gBxAz
         eopuxLGswH/CLkp2RsJ6Xfk66XkZx1LK+KfgrQVa7kjLt4BERhFyohlt+4UTf3jfoGwz
         yDGxbCRgp9t0icAHOYarPJ9MpWD/DX+iUqZMAD2vRBaJBT0d99VaQzoTUjCCTasZ1zJk
         Swf8ovhvbjpE5lNI2eNnH74F3cx/TiYsS4mCID5zVimI4zJLs+KZjtn/syAG8yxHcDW2
         Q3Ljc2gReZEonH4GaUsW46iInoTyLNuWsSra/YWG/0DUKG8s/w8Q/sg1Uyk43+u2b6bg
         SUyQ==
X-Forwarded-Encrypted: i=1; AL+hErEuBlfrtb6RywWm/3f4+IWNTMsZmZeld0LSWDQSjl9gc/6H8ArbwC/EhuOYfNHIUGbJ6PTRhtGMsi3+sdY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGD5KiTUh/8KxeZ4x5Ef8NkoK7qn6z0DbsLKU8RV6R5lqjIcj6r
	6I0jwPHqj01fIUS4OenT7j7AbbD8XpQEnTqJ1JAjICEqwJPpeEu/oLL9ixpWQsdFKktahzOcWQ6
	/FmZWCXI9lz93HT28LZYQ7D+jFLjzzsg=
X-Gm-Gg: AZFdTZfo0uU6MjbOTo7SXlkd2SxZ2kziceIsnGa7IGowpDSZezBGPQrwL6J6d/iWdQd
	8Ebk6GIFJBruwng9y2q9Fe0pchux1Hvciwr8YcKDD4hsiwBSYP+yFC90lccer4IsKcahb/zRX+G
	Eyg7aAml7Ur0nLGXDMY1RRSKXmMpDTo1ZVmmQooZat7TqiVY3rN5gd/f7L92Xgni6/+YiTKDGAq
	Im4pgqlvxTCdQSc2fqKjYitmRkinrpOWidtcc2vEf3zOGi85sQBkZcz+2q5+FVtBMZO/a10zSVE
	T/Fos3wM3SZDnzFKgQMkmM6DorxsH/pmHZvu+8+G0RHEHPzWEGW6f3IAZW7MqBn2egQjQwxtYu7
	o4ZXZde5qk8dpQre21dy+sgddR7pJ1HIEkbgOzUVAQv/NGV0cbw0y3K0m7JV+yvbDcTlvfM+oUT
	j680T2lsdGHj0vRMKjQYbaD2VTei9FLpwkVV5+1i+9g2WH5maFHgb1pVMq5o2uXgZfGhUqJZc=
X-Received: by 2002:a17:902:e944:b0:2ef:d9b8:463 with SMTP id
 d9443c01a7336-2f5212cc007mr10524525ad.35.1797397729060; Tue, 15 Dec 2026
 21:08:49 -0800 (PST)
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
References: <20261211114602.787526-1-phucduc.bui@gmail.com>
 <20261211114602.787526-6-phucduc.bui@gmail.com> <179733766259.5619.9751930454492429859.b4-review@b4>
In-Reply-To: <179733766259.5619.9751930454492429859.b4-review@b4>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 16 Dec 2026 12:08:37 +0700
X-Gm-Features: Aa3M54pQAhRWPB0r3ANzBBti-9ULSnpFqF8auFg-UcQOt8MiDC5tVVaQbJyFFBI
Message-ID: <CAABR9nFcS3RhnKdZMSGJXk14j4MyiG-oBNwTk9ONDiBhBCwPbA@mail.gmail.com>
Subject: Re: [PATCH v4 5/5] ASoC: fsl_micfil: Hold a runtime PM reference in
 IRQ handlers
To: Mark Brown <broonie@kernel.org>
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Shengjiu Wang <shengjiu.wang@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
	Nicolin Chen <nicoleotsuka@gmail.com>, Viorel Suman <viorel.suman@nxp.com>, 
	Chancel Liu <chancel.liu@nxp.com>, linux-sound@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,

Thank you for your review.

> > +
> > +     pm_ret = pm_runtime_get_if_active(&pdev->dev);
>
> You need to sync with the interrupts in system suspend - it calls
> pm_runtime_force_suspend() and marks the regmap as cache only.  If you
> force suspend then sync before marking the regmap as cache only that
> should do the trick I think.
>

Before sending v5, there is something I should have checked
earlier: the MICFIL interrupts don't seem to be actually shared. On all
supported SoCs (i.MX8MM/8MN/8MP/91/93/943/94/95/952), each of the four MICFIL
lines is only used by the MICFIL node in the DT; the driver just
requests them with IRQF_SHARED. I don't have an i.MX board, so I
couldn't confirm this with /proc/interrupts.

I found the same with the Rockchip SAI driver, where I confirmed it on
hardware and dropped the equivalent patch :

https://lore.kernel.org/all/CAABR9nHzttXqmpZ==-Fe1DqehQs350ms1=fgYRmzgC1hjWkZNg@mail.gmail.com/

Would you prefer that I drop this patch, or keep it as a safeguard and
add synchronize_irq() in fsl_micfil_runtime_suspend() before
regcache_cache_only() for v5?

The other patches in the series don't depend on this one, so they can
go in either way.

Best regards,
Phuc

