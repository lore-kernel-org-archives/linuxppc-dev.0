Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D37606A31C
	for <linuxppc-dev@archiver.kernel.org>; Sun, 29 Nov 2026 21:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=QeHhAm0j
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jd01w13dgz2xKx;
	Mon, 30 Nov 2026 08:01:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::b12b" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795982624;
	cv=pass; b=g3O5yJk4kw/qi8TYlr0KM1vseBihmOAaatbXHB/SRqpYkk0MxD5qEkG2QGTWY+UeFVrnp1CKbbnXq+3G3+RHDX2pacqNgJjfOSgrzKyIYpJAXlpPlJB9frobjWq4BEi/23XjRKu8lASPLbQ4x/mqNp6Fzqx67bXBtzcJsUOp7upTdrLmP8srhbQ/KU6wZNrWd3xkyWdFe3uzRSeQLI8uJzsoak0rT/1btlwCmbrRi43Aecnw63QY1qD6+kg7wyivsqqnPymeo6rvmZd/CEr8vfQxaR+k4BP2Z97VAM9jW+s2jpLTjnsYn/1raEyWkF1dpH4hqy0vEYNBrL6xUozPwA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795982624; c=relaxed/relaxed;
	bh=bLlGHTrQzhIsHKIOq4gDBHZw1nVLabr76OT0X3vrsbQ=;
	h=MIME-Version:In-Reply-To:References:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=muGMtxYJSp/KYWIl5Y1zbiOrTqvudFh7TsFXj1M11YXjQ4xq+oYp5XlcCjtDCjcbP3iTiwkiNQSToR6nb5LVH8B//757WTKCBC7OTMwVCru/PvbRGbjwX0LsyyRPNq3AZgTKFduQ8KMXChnzQkEkkEdoiBpcnP6CE6ND+w1Z1rlI3MZf3H2+UID81tyh2pVOuZ+QGrdYblI9/CJFaorZWfgqaVTP7OVkzbZRZ2YfX9mFB64tIVmNftmzU9OvX3M5d84aUJcSihFnIjQTNKYF2847pqK/mpNY9AY29UC7M/RhnWnEgdcIsZVI6913hr1S+G2sLL3ojvHrDp3HTheGYQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=certik.com; dkim=pass (1024-bit key; unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=QeHhAm0j; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::b12b; helo=mail-yx1-xb12b.google.com; envelope-from=dickson.wu@certik.com; receiver=lists.ozlabs.org) smtp.mailfrom=certik.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=QeHhAm0j;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=certik.com (client-ip=2607:f8b0:4864:20::b12b; helo=mail-yx1-xb12b.google.com; envelope-from=dickson.wu@certik.com; receiver=lists.ozlabs.org)
Received: from mail-yx1-xb12b.google.com (mail-yx1-xb12b.google.com [IPv6:2607:f8b0:4864:20::b12b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jcylL3WZkz2xKx
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 07:03:40 +1100 (AEDT)
Received: by mail-yx1-xb12b.google.com with SMTP id 956f58d0204a3-67db763cec7so9740777d50.1
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 29 Nov 2026 12:03:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795982617; cv=none;
        d=google.com; s=arc-20260327;
        b=W/tiUyy0WmdCmXwi63k6NmhVkE0USVqD29egRKEEM1FZ0158s13wc/iiaaczzd2yxE
         vLQN8Y7e8X6Nkr31CT0jsAG6JYveI7Sf+DnkcNH3/AbmZK6o0C532HTbb28U+WBPMc//
         RahsZAizfRlVc1tWNUdbHt69tyyTecJI02dWxtL9kXuQTaTJKwD0PMwseisplc7ce4Ag
         ed84+VvVjquSXvpYiLQIpliIhonECUjLZtRowxOkhitTJxhz1wnExi13OpJlx1toc9Fm
         8xmRu54fugzNMxsP2f/Mf0E2fp6ETToZRbmyI62L5WQ1VvbXXPQybefpV8alntKS/qv/
         P05A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=bLlGHTrQzhIsHKIOq4gDBHZw1nVLabr76OT0X3vrsbQ=;
        fh=ZkMLpibe9Yq42AtYtt1YEB9B2qV4bMF5RG6yM6MHiHU=;
        b=gvTZLBKeetwk2DEIGvA1HV8yCDdpxhisIZ/Absg+rXZmz0D2EpI8Huo6PEdD1I5una
         WMo2KqHXhuB/WRacoI0A+o293KydI2osnaWnluxL90fAk7D2vZwpSOosbIStmBiPFPHs
         HC6O+zAbHSynBwObVoJrPkDuQa1PVSgchXCsRAdHFZeRy6N4kcOvZFxuqA6U89LZsTdr
         6Y2DlYpSfzuA7prS/hJ7mAT66Tj5E+cL+iKeIIZE5sJA9nFAywSXdOv/3LcHHdYQEFvb
         spY7/WcJxWhmokvqajzwN5sg+P/LilHmdqgSBvCavqIUudKLpiZBbSCSJX3zmQYK2Wg9
         q2EQ==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1795982617; x=1796587417; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bLlGHTrQzhIsHKIOq4gDBHZw1nVLabr76OT0X3vrsbQ=;
        b=QeHhAm0jF8uRHPb7//NRZugA389j1iTpoHPBszM7TMjVWVxWGEexuq4/R0PcFjUKHR
         bffoHALnCVppEk52Fs6uvFQsLHSjBJtlvdeXp5mk8SOFH1bdyvdgOLYktwGPgXXQaM4h
         hiePhWc0GH2BkFX4D2+gu4zSX6ev+I/wfDgN4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982617; x=1796587417;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bLlGHTrQzhIsHKIOq4gDBHZw1nVLabr76OT0X3vrsbQ=;
        b=lDqI8Wv8dlmZKJX7bAt6W6lTBDHoc9f59wJ3i1pkfglyNiw02vAOKPY1AfN1r0A1TH
         nXxMgO/Qyi/DbPhWdgCcpr0arQTAlFspVHeqJs2Ck250db1v5b0SsQrpLA66Em3lNF7P
         egkCA9VogEFn7O/FISEtSMoS/0IkKoBKKx0vd0IbVh2xaVkpgKihVJ+C+uAI8wJbWTxz
         FsIwhwo2CVwvNT2pq/QUs8dPqcUvvWu8grykytxGdDcD4l9jn8NC5Rf+WW/KJtWHl5Em
         bbtQ/T3kdBr0S3AIgIq7XB+MYKk1c3PDchSmFhDyvAiwQt5arArBKHaJP4rh4oBsxsfj
         4kYg==
X-Forwarded-Encrypted: i=1; AL+hErFaDLBnybVrVjaIvZqAA6m2zd3TWMcvbpXRLZn+rCy6gwg7bkcWWygLZFxRVOQBaaZ6pQF+adl6KtUJl8Q=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/Z3cxDGA987sLXN26+sjATh23Nw6hNnL+ShAI7EGendX4+x1uJ
	EG3NlVmKlLkIxzUlH3WIPVzQOQa+0I9bXqbAf8nSLnDWTy4Dsm3ibMh/r8svOfKC/VlCVt3p4kc
	ivLnIIe4zfaC7lBd01KnwyVxGu0/O45qCIVvX1HyyCA==
X-Gm-Gg: AZFdTZe2hANGA+XqcWLshD/fXGK8TrUBmB5Fg+/MCBbbLn20Z1ZN0J3qLSVox8yXkK0
	OeWD3ZeocJ1EEfaiVOkXe1I87HedAhN1PIVvVsFEPvUb5z7kHvDgzfkGIKXavRCXxC0LNVYO07S
	tD9PmBbRplYdYT+jklaF4dtdUun0Y/gbpW6E3tpAPLIfMkQ8fWKkzYIi7JqyivcYAV2aTDJ0YOk
	o8WCoYqZUtFTy1qkxFnJKaBUfgDtafY7Qw74BEHAFTmELdZrc4ERWecijSFtgyUSG8tFk/XSDsS
	pr8zGH8IWMwV5kSl2b32nYObkJZ30eW1a8q01SixapUBGvCFWe1BGsuUzTYFiejwd56o3HiUPzZ
	kMnFyE5NQqjAv3kPZC/uyvyGP8udiTwGqSdsSyXYWhWdQGYdv3CkrReCqY4qLOrMlLtqSmlXqHM
	srvg9iJtRRKajXSrnJm8pgj0x+vbGcvbooOgvdqG6sMtSQLYSnB9eerrdYfR91aCeshPHE9/YwX
	jRxpkE8k3op5XxuX9I13OXAxp/hfxA5z1d8QTRIHaNowTB/av44ITpAPZY=
X-Received: by 2002:a05:690e:804:20b0:67b:eda0:b411 with SMTP id
 956f58d0204a3-67df44259e8mr7435660d50.48.1795982617314; Sun, 29 Nov 2026
 12:03:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 20:03:36 +0000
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
In-Reply-To: <2026-11-28-1-daily-reply-0015@kernel.org>
References: <20261128-nx-612-v1-1-7610a67512f3@certik.com> <2026-11-28-1-daily-reply-0015@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sun, 29 Nov 2026 20:03:36 +0000
X-Gm-Features: Aa3M54oI2DCcGGYlW7gIXMt6HV-OzXFvoEEorEPclvpDTAChnMXpI8mUI3CUiIM
Message-ID: <CAFaZ9epBAggphEZeRKXcFxPdtFaDP720czVTi3+R_=33XQ2QBA@mail.gmail.com>
Subject: Re: [PATCH 6.12.y] crypto: nx - fix nx_crypto_ctx_exit argument
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>, Sam James <sam@gentoo.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Eric Biggers <ebiggers@kernel.org>, leitao@debian.org, 
	Nayna Jain <nayna@linux.ibm.com>, Paulo Flabiano Smorigo <pfsmorigo@gmail.com>, linux-crypto@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, 
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 06:59:42PM +0000, Sasha Levin wrote:
> This is an adapted backport of 4e67f504ee9d ("crypto: nx - fix
> nx_crypto_ctx_exit argument") rather than the upstream diff: only
> nx_crypto_ctx_skcipher_exit() changes. Could you get an ack from the
> crypto/nx folks (Herbert, Eric or Breno) on the adapted version first?

Sure, thanks Sasha.

Herbert, Eric, Breno: could one of you take a look at the 6.12.y
version above? 6.12 predates 9420e628e7d8, so the shash exit path that
the upstream fix changes isn't there and only the skcipher half
applies. It's a one-line change: nx_crypto_ctx_skcipher_exit() passes
crypto_skcipher_tfm(tfm) instead of crypto_skcipher_ctx(tfm), so
nx_crypto_ctx_exit() gets the crypto_tfm it expects. It's build-tested
only, since I don't have NX hardware.

An Acked-by from one of you would let Sasha queue it.

Thanks,
Dickson


On Sun, 29 Nov 2026 13:59:42 -0500, Sasha Levin <sashal@kernel.org> wrote:
> > [ adapted to 6.12.y: pass the skcipher tfm to the legacy exit helper ]
>
> This is an adapted backport of 4e67f504ee9d ("crypto: nx - fix
> nx_crypto_ctx_exit argument") rather than the upstream diff: only
> nx_crypto_ctx_skcipher_exit() changes. Could you get an ack from the
> crypto/nx folks (Herbert, Eric or Breno) on the adapted version first?
>
> --
> Thanks,
> Sasha

