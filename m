Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0CD606A31C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=dMo33MV7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jd4V46lFMz2xdb;
	Mon, 30 Nov 2026 11:22:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::112e" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795998156;
	cv=pass; b=M99ROWFyZgv7Q7a19Vts6aULv/tAPefkDxihFXooIK+B/e9JDRLXM6kLvcMCBPNEfl7u53gRG5Xe063rQnK6Q3VtRtUq4AH3aQ+Tu9QK9r1pH8JSwzAiwmmtJA4ROgnby+eqZYnYoVBTsNvXYRt8rEe5ZP+CLLqGBvdwKD3ARspcqHIyAOctELm6JIMGI3qValITQvt+tT8iKf8iWC+CmmY3Irms9g5sR/j1AQOZWZrf0D6ETaYn8NrLN2iXEc70I+VCjrrsIaLvGf33pPQqnUtQqazpaV0td6NJEJZSFjlUx/See6X7CrzTdwpauApL7CIn0ul4LiayjUvB/l/6FA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795998156; c=relaxed/relaxed;
	bh=Mgb/G32A99kw7XmH8wMJ7pucwyB3c+3Z9Q1QsqGZh7s=;
	h=MIME-Version:In-Reply-To:References:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=eJUbzcWJ5giCUuoXGUhMUdogGvOJ6GToBdzOahFjOQaZk8sGsNbe4pbTbSqdLUbCV5Zgfl+50njRYHNTpyFfDidOr2b6RXdG3stmf+VNMfnydtVhsfH1xcsks31bioW2fXvQJ2OFjaKwHBBniEQF8YuSC+Z4rMJ6H9lhcIeg70oB0vhihat+awsUWd0azs3+93r4N6+eBIP+h++oSEbWsvrlx2NUAt2aEwWedCeS3YjM9RVIYKnj9NyZOkP1WKw2rpMc2mbQSu/49hf5DHX2KSZPVTx0w/wAjq3W+s2/061oLdv7X+vxU6iJD+SWD30Pxb0i9Jnnns3TBi23/ABD8Q==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=certik.com; dkim=pass (1024-bit key; unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=dMo33MV7; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::112e; helo=mail-yw1-x112e.google.com; envelope-from=dickson.wu@certik.com; receiver=lists.ozlabs.org) smtp.mailfrom=certik.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=dMo33MV7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=certik.com (client-ip=2607:f8b0:4864:20::112e; helo=mail-yw1-x112e.google.com; envelope-from=dickson.wu@certik.com; receiver=lists.ozlabs.org)
Received: from mail-yw1-x112e.google.com (mail-yw1-x112e.google.com [IPv6:2607:f8b0:4864:20::112e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jd4V32Dhqz2xRv
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 11:22:34 +1100 (AEDT)
Received: by mail-yw1-x112e.google.com with SMTP id 00721157ae682-8b4cd576f2aso69684497b3.0
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 29 Nov 2026 16:22:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795998151; cv=none;
        d=google.com; s=arc-20260327;
        b=hL0QmrVUYMnFy+RgGXdQDI9kXqTw5iDM/zMBxK3BFkvM9HmMxYN1nYicdZJbjTBjkQ
         +DX/7JIZzLOdxZcEOHF2LNWinuz+WOTYUqqrDTd5/0VZSvAa39NmpE8DBxuPmnfTpiEB
         dj+6fd7bqkvHedSEYOiqZDNgktzC/KDdxQ+nOxnliJcXaXYRv41uzvR6H/rezPBf+rkb
         iI7fs3I81xkhfwoH74CVCrWGNnV6hwrKcDAIUQP1xWiD1KKYy0OSDeiTAySKYDuUb6kB
         lxOqspgvsMGMzM2ec0Dlm3BfVsGJ+87a2rijWx2e/l2Np8WdFVwjSHP3zXxvNgiLiQDM
         ZPWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Mgb/G32A99kw7XmH8wMJ7pucwyB3c+3Z9Q1QsqGZh7s=;
        fh=YEoMHNGna+2WHzzjzsTEJ/ladB6ob0tE4sJBsOqtM3A=;
        b=WxDUwtvSikSoeYcI7fhIvD12YAXpaeVJ+CiLiQueXkwnAH6BzAgFwo8fx9GFM85ovU
         /TcnloqIclMLFKXbY0X2PuQHDk7jYRpXygDV3e4HPj1X9B03MAVp0V2bXizUnUr012z5
         g4E0D7og7Aizp07IEsLL2MpyHTX6aTpGa1NlStd6myVschGyy4nGadpKWi5xiyML7nLf
         TuM9lXCVqLUBAoLdvKH5BNUVMJUSQR7cTyfo8qs/ee1S8Xj9hPpyVH+3HhU8WAswZ0wk
         u8C3Kh0ncBXBJMVLHXpV4vQXuiRE4/NWf5aC9H5HRJMsUXkzPqaXQeDrX33KgnKQqSst
         fHYQ==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1795998151; x=1796602951; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Mgb/G32A99kw7XmH8wMJ7pucwyB3c+3Z9Q1QsqGZh7s=;
        b=dMo33MV79ZloZK8InL675xDgjRtFpSidA+6mfWa68lzvBrIn5OkMZ7ha2ZMQxVGFCY
         yGZlryqKflc4nRWnI54nLXPA2+NeOJd53HuuTuxlVnRQXAfRDFV3FbvXr7RzpdEZJ5xz
         GmqINjY9QmscK9yvg1xxv/jbLTfxW1r55/p+E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795998151; x=1796602951;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Mgb/G32A99kw7XmH8wMJ7pucwyB3c+3Z9Q1QsqGZh7s=;
        b=vRsSAS2SYVvLZHIIRqiTqikaPy9WkX9u1Gl4NIa/aIwNo1Y20AXSE6fSNlK/RCBDk9
         VARvbYRIvnHMVET3Bwwqgsp1OzKvvLRzjO90CwoY++cI2U0WSEa8spTtRdwdmt8wmJQX
         YqH4NDzg6yfKx4tTXMFYS/CHNcts/EhMZGuw9kwTWEGkPq5HDfCUa5A3Ctf8RP7743s/
         sP/GYi+3vXC/qxljkyhIxYPZASf8pHGLDL9ViQUBST0dzCaYuey81ppucrHjdIlZmZxn
         3b09UQEff5oTZ+tl+J6DqDSQqXH24tgN4O90yEB7sp7BISi6rsHnoZeJvHfTgSAc3naa
         afIQ==
X-Forwarded-Encrypted: i=1; AL+hErERb7CPxXetwMMeNhJolQx0ZJjlNT9Srn0O49V7xFsAqDy7/xO8/QYsHd0kmi17h39/YturPBowmIgIzps=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8KmzeBtVkqXYKOk5bZR9Ee1Axo0oOZhPFaYP1WjqO5DtbPFyln
	l9aYUhmclRbFH/EUYRbNjw04QKwDT53wjV0BROKeNGXrho4rzEMUekKOdsPVK1i/gjWIpTuwzty
	Rxhn8BTAcFO3vuh0FqmlsioRfG8Iqze1QiF8T1aWlog==
X-Gm-Gg: AZFdTZfBwKb5GB+pMqapWgiUZqzgsfwb847tAM59QqP6nSt/Gputzl92tpTAg4Y+nr4
	2TL49l50bXXj4S56cNh/4oBaZZLSBPadYv1kbn7QI5Fp3Wf2ItBx45iumvs+Z5fRdwIB/+lnE5n
	X8SrJAw2/gE4KLS3OV2Jyf4jjYY+vORoVOwtsmZX4n74wCCLEeBSSuPBXyR7lK97JAD4dCKu9+j
	RJnT7ToQb5qUEKr6P6scTxjeUOyzLOMSdZIwizxfPS8VfP3QaT8xW58ZMXTremyIx54s0SrqIX5
	rEzhrE6p7Vkn0XsSI5zfLeaxnUcnVsZU1un/9Shg+2ZjEe3wm2Em/C0JgLvSPOY13GhXOl/3GY2
	GxX7N2etPr3jd4jTmUw+OskbZITXdf0aOz9Dl/XJRjmTm6fJ30EEcreizVcG9mwVXz1s9MNwTps
	QsZUKmDeCB1Pl9Z72Et3SfTf3H+0YONOPyeU5hha4g8+AWvpxGTixzG31ZlvoNSa3HY07p3PAv5
	+nT4DH4OHu+Wus5YSEt6pOoPCR9/qjoX9OZ
X-Received: by 2002:a05:690c:63c6:b0:8b4:cc9d:967d with SMTP id
 00721157ae682-8b520513e7fmr132472387b3.59.1795998151540; Sun, 29 Nov 2026
 16:22:31 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 16:22:30 -0800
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
In-Reply-To: <20261129223818.GA2118@sol>
References: <20261128-nx-612-v1-1-7610a67512f3@certik.com> <2026-11-28-1-daily-reply-0015@kernel.org>
 <CAFaZ9epBAggphEZeRKXcFxPdtFaDP720czVTi3+R_=33XQ2QBA@mail.gmail.com> <20261129223818.GA2118@sol>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sun, 29 Nov 2026 16:22:30 -0800
X-Gm-Features: Aa3M54rCU8dAN974gBxF6rdEMZrUfaCbDcNgkX7P5nNixF7vHxYo-E6M_EoPRao
Message-ID: <CAFaZ9eqHrMKeiN4tFe5vxduJtHZ-_gAwC6VO30ONVSD-TNzqbw@mail.gmail.com>
Subject: Re: [PATCH 6.12.y] crypto: nx - fix nx_crypto_ctx_exit argument
To: Eric Biggers <ebiggers@kernel.org>
Cc: stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>, Sam James <sam@gentoo.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, leitao@debian.org, 
	Nayna Jain <nayna@linux.ibm.com>, Paulo Flabiano Smorigo <pfsmorigo@gmail.com>, linux-crypto@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, 
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 10:38:18 PM +0000, Eric Biggers wrote:
> Acked-by: Eric Biggers <ebiggers@kernel.org>

Thanks Eric, really appreciate the quick ack! Sasha, I think that's
everything you needed to queue the 6.12.y backport.

Thanks,
Dickson


On Sun, 29 Nov 2026 14:38:18 -0800, Eric Biggers <ebiggers@kernel.org> wrote:
> On Sun, Nov 29, 2026 at 08:03:36PM +0000, Dickson Wu wrote:
> > On Sun, Nov 29, 2026 at 06:59:42PM +0000, Sasha Levin wrote:
> > > This is an adapted backport of 4e67f504ee9d ("crypto: nx - fix
> > > nx_crypto_ctx_exit argument") rather than the upstream diff: only
> > > nx_crypto_ctx_skcipher_exit() changes. Could you get an ack from the
> > > crypto/nx folks (Herbert, Eric or Breno) on the adapted version first?
> >
> > Sure, thanks Sasha.
> >
> > Herbert, Eric, Breno: could one of you take a look at the 6.12.y
> > version above? 6.12 predates 9420e628e7d8, so the shash exit path that
> > the upstream fix changes isn't there and only the skcipher half
> > applies. It's a one-line change: nx_crypto_ctx_skcipher_exit() passes
> > crypto_skcipher_tfm(tfm) instead of crypto_skcipher_ctx(tfm), so
> > nx_crypto_ctx_exit() gets the crypto_tfm it expects. It's build-tested
> > only, since I don't have NX hardware.
> >
> > An Acked-by from one of you would let Sasha queue it.
> >
> > Thanks,
> > Dickson
>
> Acked-by: Eric Biggers <ebiggers@kernel.org>
>
> - Eric

