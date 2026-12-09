Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D3F6606A68A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 05:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GY2hHQNW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkkX60SrYz2y7W;
	Wed, 09 Dec 2026 16:13:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::62c" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796793237;
	cv=pass; b=C7tiHsQjExKegVKk1YCGhSgzxehADxL3xDDHItqFLVimblIbK1TgAu5NjG2VvRqwKSHDn9MPhiGeZEpVGjIRSAdACN2Bo2zOFFwdOdBp7xTy/azv8qGbv/PJqjDmwRD+aBc6bepxs1XuhLt5D3IZCxid08RGhhuByZFGkzmr0tsif/7PbyePIbY3oA+iziIZPEdXVlihVIywIC6s2PnNCtJtPJbivQw/KXifDgngQCLjqWaZEXr235nLCr6pkMedx9ELzFMwVNfA1LYhyCJ41Ufb0ToAmt3bgoddob72H0FqkrY9ufD3LbVl+vFkQCe1Uo2v7pv48iuQgwB0KRpbIQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796793237; c=relaxed/relaxed;
	bh=Qf/P5MWdjNikYpI63Vj5Xv1vs2LVxcGuA2wkLECLHBc=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=FjoHFusi+lAJrb3UKxpfPSKENqaKHkeSKX/5zqGwccN4qFEvt+H41lqEdZI31K5bC/irhmD8JlbXxnJ8Y90C+KmdbYCNT45vRboTNUEzH9CO7+ZdQIPf8Af9lL6uwsw0RZQTO6lgmVsr/Ih9xLr/nodkqALBglv5uczWOWtklEp6OHm552Smn7gXkxT5/+e0EYCO7/eEwusEMl9GprcCEcLWwg+Ki+nknVEM7iuuXU1+DWPhfbIHmENBnfgNLoZtyvf6pVl5FWxc+ZtA2fW7wj005GLoDg+PZB8ivZ6VkrCVBOfIbwA8OzDcJprnitzDzSaste0VMyjNynL7sGbR7w==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GY2hHQNW; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62c; helo=mail-pl1-x62c.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GY2hHQNW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::62c; helo=mail-pl1-x62c.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62c.google.com (mail-pl1-x62c.google.com [IPv6:2607:f8b0:4864:20::62c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkkX513ftz2xyj
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 16:13:56 +1100 (AEDT)
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f066274caeso2265545ad.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 21:13:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796793234; cv=none;
        d=google.com; s=arc-20260327;
        b=XIwRQgvDZmVmasdCmZrJZDhKPonsH58ff1Q7vDAbcoJ4bu6joVn/WD56frVWHN7E1X
         2XJdMYdN8yxix3I587qbnHjZel9usRmKb0KwuQNS980ad61Q9mAsZylIPsL2qpUWHlpS
         r1z1a515p8NWAak2AVDKFO8g1NtJCnWjbo9x6YXfATp8R9ksUsdHxAcz8+X9Cx7aTpxp
         eKs3SRMhRqGjmpiGETfceHIbssK6xrBPnTU4z757J3durailsGSnRcqaA92A36ebiMZn
         TcgR/H/CjiGOKCB4CUTR3eyNmIYE8028LlDZw/yMNhYxvhDoY2RRnZT6VhzgRY7cLzNA
         VbXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Qf/P5MWdjNikYpI63Vj5Xv1vs2LVxcGuA2wkLECLHBc=;
        fh=QkwdSqjhCnuSmKcX1xtZ8BqEp1rS4MzsSBugocPFKeY=;
        b=oNOdI2ccGUNhCmlXsOyQTrzsoVCVq7HiSwA+ju1nJE/A7OkAp25NQceigO73oTRwPc
         utC9mspU0Yk2BQ2osUK4zIBPXo3HAi/Aq4sFTeAy0zRWm5qL9fAuJjGl97VNw4usGbpY
         aSKQb235EPLK+skN2UyFEthGNqAkDHREvZZAK63kUjuQ7wLlLSRQuy05HhjSxSUJj9RD
         DESSZMs6rEHsL1Sze9450F33gioyQHaUb9C2HiqX9lzLv+TQSuJiuh+WorGI7bE21XLL
         LROXCOeoPV/U4KOYoPwcEQKegYMDEiErtubIL/ma376t8wKKBDpY4nn2+Y0MI+Ia6zId
         9yPQ==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796793234; x=1797398034; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qf/P5MWdjNikYpI63Vj5Xv1vs2LVxcGuA2wkLECLHBc=;
        b=GY2hHQNWNfbWFseabmRO0dNJFOTWYNIzM/IYEqqbbvhE1qCm5axrE0G0MY/xTAugNB
         zFn/loO8ZC5VQfftR+7uM0Bw7z40VmN6Lvhuuh1n7GR7gjbaFTBVCpGfZ47z6O+6uTgg
         +I+RenVXIjOAUq5Pfrk4JPRjwUk77xkNWOkz10T6cYHLTN8I3IrTDOVh4PZbXwFSX5VP
         NvyLdFVTXS42su2YwHpzrK2TI8dHvUFhoRLMx3QLOt+ZgqCUFw78q6nlGIbOBBwQV2CU
         4bVYc2pZU0OZmvwFOorIpoPJifzb2mzv+3Lsv+Y6rZWdXJvuHeorwDqW8Aw+MSh6AD++
         t/TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796793234; x=1797398034;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qf/P5MWdjNikYpI63Vj5Xv1vs2LVxcGuA2wkLECLHBc=;
        b=WngSSdKUrODkfmLdIFEifA74IYjZEi0FzSejt/Ss23f1N9LhN0Rp1Bw6/nfYbhDUdP
         nXqwRKuU3KMr47U83UypMQSwqYIA1gGFvorUESIwOEuW30m4Tu8bqmBE9XmpnjGKLsWZ
         GeV/b2dH8BcV7tJD71uW5sKcE4Hd9eX1TaQX+fufboo5soKgNjaAFWkp5/4/Fsu4hicU
         7jRguFk9gqK+TTEdS242HzC7y0ia3KZqwrQymb6QZMxaRDYx/5bcbaGSHE1FubCZ4C5S
         CGH2KD2q+8ge2W8TAKSrwV0vhvWbflqFdt8sKqnopD+WLScMTZt81enasWdqKhc05rdI
         ZVXQ==
X-Forwarded-Encrypted: i=1; AL+hErFJ4FMKIAqHiEkn37bkmDQBOjiZM7gMfifw/nGpGG+84mlshSwFNvtfyUZUxRfPdiuF/5l9Zq9HpiyUyec=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEGjFup2xJwdQtnXvstm6UVhQFG6KtxSe6bOKLOJRLUoh/GpEcL
	vammDzWckFYZbiT62Bk/3gCk6focLZwDgu9HChj3KqlysIGYG/zKSawKn/X9nvRNALVwB0NOCyE
	lyCaE+g29FWMo0ttUpe/ezrNARQogEi4=
X-Gm-Gg: AZFdTZcbIHB8kK9shzFLkst5BAtjRfiF3F8BZjMW2fewyx+1O2asKbQmfgyoCj9RG4g
	Dp+Dp3S+Hw6N3c2Xt0YSQbbBZ7p9vrRW/j2jmMXLIYNVg1Aru0QMih+67hpxV+eddvitTDtTEkF
	h9xKO6DGeImKX95lLRnbRqhM9p3o1HAjBg/ds/89nfk05JQ+daMnNzmPRE4gWkQgLFkxCWXQMaG
	ccTvA58XsA0RmzJo2L2WW7i8Qkb7kAiMOBYlZ1KDQ/QeRhis3Z2co7UDNHiu9xHW8OyqW96kR5B
	f0Ekc4TX4PmtD/Ve+KWy/d+2c6aRDmM8ii4hv4LwdNdKAegghwwoNVYqvVRGG1uCjpXMWHvRmL8
	rAcS/1AchPC2wjD+pqJC8MUnHR7716L37WAbVZU7YkiExDVp0dCCSDfA1zn8ePc2NnIXRfzDnBy
	42pYufy6SWUbvR18zh0MFiCoXquJ03rljLKWIgdciYwRORfdxD
X-Received: by 2002:a17:903:3903:b0:2ef:e97a:917c with SMTP id
 d9443c01a7336-2f42c33e808mr16230045ad.5.1796793233754; Tue, 08 Dec 2026
 21:13:53 -0800 (PST)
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
References: <20261208111208.58926-1-phucduc.bui@gmail.com> <20261208111208.58926-7-phucduc.bui@gmail.com>
 <179673577059.6344.4425470136811015300.b4-review@b4>
In-Reply-To: <179673577059.6344.4425470136811015300.b4-review@b4>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 9 Dec 2026 12:13:41 +0700
X-Gm-Features: Aa3M54pOqcck27rHZIpsKbFzddSeL89QcYOUtqkwOcgaJ304BBWYWum0m0rSW44
Message-ID: <CAABR9nELc5ZcES1i7GNOdwTTSg2BjN0+1P4ZW-6sYvs1S6RaRQ@mail.gmail.com>
Subject: Re: [PATCH v2 6/6] ASoC: fsl_micfil: Check regmap_read() return value
 in IRQ handlers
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

Thanks for the review and guidance.

>
> At this point we've started acknowledging interrupts in the hardware so
> IRQ_NONE might not be appropriate, and if something suddenly causes the
> regmap to transition to cache only in the middle of the interrupt
> handler that seems like an issue that needs some more careful
> consideration.  Note also that we're not checking the writes we're using
> to acknowledge the interrupts which
>
> I think you need to hold a runtime PM reference over the interrupt
> handler, anything else is liable to get too complicated.
>

Holding a runtime PM reference seems like the most reasonable
approach, though I'm not sure whether MICFIL itself can raise an
interrupt while runtime suspended. If it can, returning IRQ_NONE
would not be quite right.

In v3, I'll use pm_runtime_get_if_active() and return IRQ_NONE at
the start of each handler if the device is not active.

Best regards,
Phuc

