Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9D3606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 22:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mBtoMHBF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jh6KJ2Cvqz2yLY;
	Sat, 05 Dec 2026 09:55:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1029"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796424932;
	cv=none; b=ggd1zX6XhSMaACiOnjSM400G30k5wCM/fdzvSU26HUEswyNjNxsU94BaDQWZeXYSv0fAwl0lIjffOy7wn/080JsXRxpmGirGrCzb7H3cVE99t61p/zzgB7o/MRFcIx2FMViE5F9cHm2rqYnJHzwPD4iYY13tQJsBX61PxeTxfLXWot8o7wFOQEzFidj7EX8cfih4p1BMg/R3+792zEzD0deB7aN92/jm1APX8VGTIdEkCUcxlEnUOYEyx33WirdT5uk6h5tOL8UIhSOTbdKRHMb+xobcKE8bH5oeW7HdRUbVR31ZqWIbS4iygCcAcPLcKeJRQ111j+Vkg6WtFTbmUg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796424932; c=relaxed/relaxed;
	bh=krQKpAi/jDShCPPaxL0op5W7RGGznvwsahnf3GqPjME=;
	h=Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:
	 References:In-Reply-To; b=hT540JDZsuxGUZzGx0aNEH69zBZPqinR0ze82K7I/8boInOwky16yPLkrShcba20BIFtdcW+FLfqklzSgsYMqDKmw+/9yuYaF8zletgUfkrExBZm4orxyQY+613EHrQl9G42BIfBffxRbPWiBz3mF1jX12cHRtAYQlKedm7gyPXTQCZt1Lw7y2jG/6ffRlA7ktoU25l/sAeRcs1VskA5RVILMRZp6xZgBdwT28XMVm+XAxP+0n8S14lxuS1L9/ynkCfi1ZVGNe8ZERmDEZBm8JdJymp1WbAbzwO9LacTA8jC+kpeMPcef3Ms3TZnJPnxrj8x7fxC/Ae5PfVSM+Qugg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mBtoMHBF; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1029; helo=mail-pj1-x1029.google.com; envelope-from=dmatlack@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mBtoMHBF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2607:f8b0:4864:20::1029; helo=mail-pj1-x1029.google.com; envelope-from=dmatlack@google.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com [IPv6:2607:f8b0:4864:20::1029])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jh6KH4H8fz2yHD
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 09:55:31 +1100 (AEDT)
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b402824d07so889151a91.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 14:55:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796424929; x=1797029729; darn=lists.ozlabs.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=krQKpAi/jDShCPPaxL0op5W7RGGznvwsahnf3GqPjME=;
        b=mBtoMHBFbZwM6UBnVY1Cbqn0HYxUMC+akEfer4cZYE9ZX6pFjWW7Lp/hcn77YEXskm
         4ig9JUzBDFlY/XkCN6vmBu+/by0DETexR9Ht4JyexRSf+IeQw/tT7RbhiuUT2yAf0gIy
         gqqETCfgKLnIbJpnkG8P7UeJP4SZDfL1uTAxR1+vdfGG5vAfYP0aSNFOycR8C4c5YSdC
         PWNMwAnH9Wpt7U+Bt6kAmaJWvyDgZUxbMh02PVCiLJza0x639BBtNgncIC7/ctoSoIZf
         laByj6Sfhj3PskFqSh0DC1q1L8MOnKetVJBtcMJWc6Q/lmg79eRIFdGR+i++J49y1pKU
         QKYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424929; x=1797029729;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=krQKpAi/jDShCPPaxL0op5W7RGGznvwsahnf3GqPjME=;
        b=dswD4DvC4ExX4Z+CARvQ8U+1J3BEehDkDsoq73CA6b7vADXrbL3oALMwKwmNSbGVlE
         fJAiyh75G65UqIIqUmTqPSw6FgexwO+4UWhKj2VYrfi0mwnaHFPgFW9d4cRBdKQDONyj
         LM0CXsUtjxyquDHdMmOxGBFmY9WpNjHXfbbBPWVV/2CJd77lDopJD20fEneCQ0yRrIjz
         bzLvo1MoYssjb57xrNsKWkMdK3pInc57kR0GbpuXs97mkOzRabePprckAYLZD4Uh+NrJ
         3rioSZVykLLS3eKJTx1tjnb/LRWcW8pZ1jd+yfYWnSVrLhYIFOmBa53+74IAh6wIE5yO
         VqtQ==
X-Forwarded-Encrypted: i=1; AL+hErHV3DBVL2FVGII2gviGA3Bo4ZnfNwNl0HMn/sh4MNlV+dMM8Gv5m3vv30twvX9VCdCmg834chXGIWY3uoc=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGhbl0VZHqtWY6feAEJ8kQ3h/uBgoPbKm/4uf1hnq9Dgu8Ahn3D
	A1nfAgpbeV3yuKjtGX6BUE756RqivYxoVo8sTDnu6sDB7uBjOGOzkYtFzJYUpOxOrQ==
X-Gm-Gg: AZFdTZdPPdmkz+lWc5Sxihf0zunC4HkdudhsVG52ubCzmLi9qlpsL9gZAMt1JAUfh3H
	j+SbI0qFGDoJ2wW+t/5YdEHFMoXxX+f5NNkTXMWoj5SkewwK4WhljlLDS87k48zUHaMf86wI12d
	4c1urR+4pZdcABcnnfbY2BtO13JFy1EQ4lJQXh5ayaDKytaSO9kFwActJ7JgEZZu+erdWsJQjCl
	xefjcUrh5bhGNgdFnKSMLxGWb6hAT6NOtsWcrulHvgUpoEDxDD7ks//US+Zu80SjQ71v00tHY5X
	447ICu8vzPqkUQrtBKq/Hmgl5GcEXRndJ+kx8MEV5HmfBSfATTBE7Z+h5mYymDStVicSZfB1VH7
	wkG2Dnwfs4zc927DUOQWY0/QHuRDRm/iw0RzQdk1OH3Ez+ySGcZ4rePh4PtpxwFcTJNAaTEUOZF
	+UY2oJfD2nR77DfsSZL2WDnZDDDmw8zVs6u98i1WzpwiFFbIiNd8rmpfJ9yrA4G2srAmRo0OvNn
	yeUTxzBLYeiS7K+4Ragp5dym4Y7Ac8yLcdzqPhz/E7+JPVTgA/8pIxcMrVVqQ31YXYC2zInhkSR
	BcTgJVqwdC16y3a1ujfQkL9DDfmoxse3oTMQfPsRUf3UODA7D16J+y77BGuj2mz/
X-Received: by 2002:a17:90b:184d:b0:3ab:4f1:4f76 with SMTP id 98e67ed59e1d1-3b5e06628dcmr3246630a91.24.1796424928808;
        Fri, 04 Dec 2026 14:55:28 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm5863919a91.14.2026.12.04.14.55.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 14:55:28 -0800 (PST)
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
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 14:55:27 -0800
Message-Id: <DNCBHMQP8E1H.3A7UOW2KCJZAB@google.com>
Cc: <kexec@lists.infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-pci@vger.kernel.org>, <linuxppc-dev@lists.ozlabs.org>, "Alexander
 Graf" <graf@amazon.com>, "Alex Williamson" <alex@shazbot.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josh Hilke" <jrhilke@google.com>,
 "Mahesh J Salgaonkar" <mahesh@linux.ibm.com>, "Mike Rapoport"
 <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Vipin Sharma"
 <vipinsh@google.com>
Subject: Re: [PATCH v2 01/17] PCI/DPC: Allocate the DPC save buffer during
 device setup
From: "David Matlack" <dmatlack@google.com>
To: "Lukas Wunner" <lukas@wunner.de>, "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-2-dmatlack@google.com> <axKnTqO7TXbMx43H@wunner.de>
 <axKpQb6kjwNRIn2w@wunner.de>
In-Reply-To: <axKpQb6kjwNRIn2w@wunner.de>
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 3:51 AM PST, Lukas Wunner wrote:
> On Fri, Dec 04, 2026 at 12:43:10PM +0100, Lukas Wunner wrote:
>> On Fri, Nov 06, 2026 at 12:42:02AM +0000, David Matlack wrote:
>> > Allocate the DPC capability's save buffer in pci_dpc_init() rather tha=
n
>> > in dpc_probe(), and report an allocation failure, which dpc_probe()
>> > ignored.
>>=20
>> Good catch, could you amend dpc_probe() to handle the allocation failure=
?
>
> Oh I realize now, the failure mode is that save/restore of the
> DPC Extended Capability isn't performed.  I guess that's all we
> can do.
>
> In patch [02/17] of this series, you're writing that this happens
> silently, but I don't think that's true.  The user does get a splat
> when kzalloc() fails in _pci_add_cap_save_buffer().  So they know
> that something went awry and that they'll have to live with reduced
> functionality.

Good point, this is actually not silent. I'll fix that up in the next
version.

