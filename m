Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5B8606A33B
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 15:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pyWScJET
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrWwv5734z3bsR;
	Sat, 19 Dec 2026 02:37:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797608223;
	cv=none; b=JlFWXOh+Elk8Bik1BEvM57EdrZzgiFQ6YMDcpPlpni8jrzP8pBJyRJAamzwvwg6SveJSgBDpwAi/G1ZMGk1Nj+Z2YB7nbLnBFvqefldn0uKmaAZtCmeQeHuvQSG3Nyd45euMiM+tELjKHmH57e3ToPi5B+DYwmim7iFMIlE9SWz+frn3jBr3m6xE/OIbn2SDfjqH4VKzNyDRJ+tKklnkswPhLwa9juUEQHIfYw6UM5DqMDmiHDLr9Rvt3VamJOaUyh0tyg6uWjeyxgnKW7X9FGAjxiA1/y1fMcHxGuVRRawBT4xQG+2cYge1w5qdbZIscQqYjgcXzPpcEGQbceCilw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797608223; c=relaxed/relaxed;
	bh=RAEmoKCmox/CG4ZH4ueGFz7vOJrov5PrwxSzEQMBZ7I=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=YPmoKsQw9l5J9kjK87WUNUtznTUHwNRrP4eHojFKDRRe2Q6KD7rO5iahH4vRc2hnWgrvC8p+S3Tvz06LdwqDvlO8bXqSHactI389sTIJSxsqcEInDuH6mvurT36/PXesSE13XAAvrOvygLpU04OvHXx0y7MtU4Mdd+H8XJ8W1IvTbRSC213xqft8N+5wyCMhl25nE/XhPbMWp/q44mMI2bQzSeKKntOaRYYphb8tXT20gnHNQh3uo8F0FzLF4OUfGucOO/JWBt/eg1x4r2sNLP7G+M8lZMtkDLS8rqaVwrukBbyY36pWjThCf3YvAo+3R5PkJgXcHQT/f5tOY9aUvg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pyWScJET; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pyWScJET;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com [IPv6:2a00:1450:4864:20::32b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrWwt2cWVz3bW7
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 02:37:02 +1100 (AEDT)
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so10945615e9.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 07:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608219; x=1798213019; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RAEmoKCmox/CG4ZH4ueGFz7vOJrov5PrwxSzEQMBZ7I=;
        b=pyWScJETNDU7WB5bJRjLmfa6FIazYt3zAD4joFOc7dXPASwH1/l9FKJoYXvU2x6OAd
         DFYM1j71YQCfyyre3cyjWjdW3F9Vvd5Hqo91HnywpW/Bhu+qpdk+fyecqQjQg+rwGaaq
         qFiijvw7qJMTa/n6/WGH+HhI5bPdOFP+das/r85Qz4nRXlB0DeDEN9qptxVrgoDSv20p
         zqDklotbXLOQYGRJBD3/2lNijUArTiudmtOKDnEwPOhjUQf+3CKFGS1RhObNZhicHl/m
         I3A+PI4Pkm2tRqyR+U/8ATfP8hU3a96b3GXq35N/zgTQfcs0keEkz6anlBrix/LpnN+4
         nxZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608219; x=1798213019;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RAEmoKCmox/CG4ZH4ueGFz7vOJrov5PrwxSzEQMBZ7I=;
        b=PSjrLka8ouCgpWs8SojYkV+Hu3h6jW1LmdurzFNSy3NGOLif4AYbflAFZ80rikXeKF
         Zio6d2zIJWqxSUTNlvMRgEvHByMS49E0IUTjB/RHPItLxvAm6oOm96bCJc1jy+jevLjv
         ZRTpjd+d23ZrMfctXxb7unjzHu2PfU4YP12TOj9rzfh8sdE0aWvSK+4GragA/RYjm9EP
         7ck/cD3+W1ZJ1AsJYM5SrxVLa+bhLB99PIhiYNHaWqgUUss37ul3nPEvs7Ajo1OeZ2md
         0FzsIZ0TKacowsch9F9IB3SG3JQiuB5utNL+ebYx7NyEsB+5B95IX9700OM9uTBnI8s9
         G4wg==
X-Forwarded-Encrypted: i=1; AL+hErHQlVCs7izCxnGMEjrmcUk+mUHYmWhyZx2knMpclqeZmjzf0gs6AbWtnxP+mT6qG5N5MPjFvGFwH6pJz0k=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEvY+aNRl0XYq62UJ8TADGI/LbxbBz8w6DqpKs0qsXSDxi+M5Bt
	4P8moN6wi6C84VPC2ghYqFLyVKeaiGiQUywDYSZ/HpLBbs6icGCcnx2q
X-Gm-Gg: AZFdTZfT+wV87p08TLK6mzpXVCitHiYDdwOBDHm5t2FMhQIoyj5w24nffB5ZaIJ8hzT
	Ou0KKriGdWN4ebkvqYwsw6DKQfSx4OFIND2PyIqphfR+v+Phyb6kf9tvzvTz/qqY1Tddii8ifu7
	lG28dQDx2EcY9ffDDrIWOS/pkfnNoYK/YWg0YA5j1rNJqXwE2pxdM3FhqSPbxYKzbDKhDvwO4Vy
	bQDkhYFoU4LohQptZznQDYVFh/csvnwBTCvGoce+Acsx02ApCc/A0RL3AnNU7h+cr96e7carY2k
	/s7OG08yMo2a1l9MbHnU4pdqktQiVUBJgyEJyZdULD0JnxF/vfYAwUiOlFiErqd4X5tWlsQWQW6
	pZEpHwV6f+xF/EBrRxZAERaGcYDm8vccjvr53EVT7Vkt7b9W14H/kZiyQxp75Sk8wD65hE3tLPf
	k2os0rmvPL9YEdE8C1Z4/fqBomxTaxeTh/ZV2+v6vj54/9Yhdono0s1C0YGslxAyRgr0H/CmqSS
	SDBpiTOsbiCGJLTpPVEFOWJu7JzGispZpO4CTmMpzMD56FLufLy8cvA0cqqa/dMo/+s/jU9gCgE
	OVIqM3/2aDjt33voAqF+t8cHogVPMFXRFcrrHxGD2mVJN32OLN7ZF+WYEoIeeqbBLD9WGOMWKMW
	oJB2yYsRP4daX
X-Received: by 2002:a05:600c:3ba2:b0:4bd:8fea:5795 with SMTP id 5b1f17b1804b1-4bda5ee1f50mr48682765e9.4.1797608218606;
        Fri, 18 Dec 2026 07:36:58 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf5d87csm3558925e9.0.2026.12.18.07.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:36:58 -0800 (PST)
Date: Fri, 18 Dec 2026 15:36:56 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Arnd Bergmann" <arnd@arndb.de>
Cc: "Helge Deller" <deller@gmx.de>, "Helge Deller" <deller@kernel.org>,
 "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 linux-mips@vger.kernel.org, "Max Filippov" <jcmvbkbc@gmail.com>,
 linux-kernel@vger.kernel.org, sparclinux@vger.kernel.org, "Chris Zankel"
 <chris@zankel.net>, "Geert Uytterhoeven" <geert@linux-m68k.org>,
 linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org, "TAKANO
 Mitsuhiro" <takano32@gmail.com>, Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?=
 <linux@weissschuh.net>, "Andreas Schwab" <schwab@linux-m68k.org>
Subject: Re: [PATCH v4 1/7] uapi: Fix struct msqid64_ds for big-endian
 architectures
Message-ID: <20261218153656.382f5af9@pumpkin>
In-Reply-To: <9c2487be-dc87-400b-b629-e680a608c221@app.fastmail.com>
References: <20261217203946.4540-1-deller@kernel.org>
	<20261217203946.4540-2-deller@kernel.org>
	<20261218132811.70a09a6a@pumpkin>
	<94c1a905-17ee-4ec6-be5e-5934d2cdf530@gmx.de>
	<9c2487be-dc87-400b-b629-e680a608c221@app.fastmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 16:03:50 +0100
"Arnd Bergmann" <arnd@arndb.de> wrote:

> On Fri, Dec 18, 2026, at 14:38, Helge Deller wrote:
> > On 12/18/26 14:28, David Laight wrote:  
> >> On Thu, 17 Dec 2026 21:39:40 +0100
> >> Would it be clearer to use _u32 and _u64 rather than __kernel_ulong_t
> >> for the msg_time fields.  
> >
> > It might be "clearer", but that would be very wrong.
> > __kernel_ulong_t resolves sometimes to "long long" (u64) even on a 32-bit
> > platform. x32 and MIPS n32 seem to be such platforms.  
> 
> It's only x32, and that is probably going away in the next merge window.
> MIPS n32 has the normal 32-bit __kernel_{u,}long_t.

That means that n32 needs to be excluded from the initial check and
select the correct one of the two 32-bit options.
See bit lower down...

> 
> Please just leave x32 out of the change, to make it easier to remove
> that later along with the other __kernel_ulong_t references, and
> that means you don't have to pretend that these fields can ever
> be accessed together on 32-bit architectures.

Doesn't that also mean that the __kernel_long are always just long?
(which does let you use %lu)

> Note that things are more complicated for shmbuf.h which only has 48-bit
> timestamps on mips32 and sembuf.h, which has 64-bit timestamps but
> has the upper bits out of sequence there.
> 
> >> And/or test sizeof(__kernel_ulong_t) == 8 instead of __BITS_PER_LONG == 64.  
> >
> > Not 100% sure. I kept the __BITS_PER_LONG because it was there before.  
> 
> You cannot use sizeof() checks in preprocessor conditionals, so __BITS_PER_LONG
> is the correct thing to check for.

Brain-slap...

> On new compilers, we could use the
> builtin __SIZEOF_LONG__ constant, but that is not portable to all supported
> userspace toolchains.

Would that be wrong for x32?
Isn't long still 32bits.

> 
> >>> + * Note that
> >>> + * - powerpc uses the high/low layout for both big-endian and little-endian
> >>> + *   userland
> >>> + * - MIPS n32 defines __mips64 and uses the 64-bit long types, even though
> >>> + *   __BITS_PER_LONG == 32  
> 
> It looks like this was the case until 2019, but I broke the uapi header
> with commit caf5e32d4ea7 ("y2038: ipc: remove __kernel_time_t reference
> from headers"), failing to realize that __mips64 was defined on n32.
> 
> I checked glibc and musl, both of which have their own definition for
> msqid64_ds that matches the compat_msqid64_ds layout that is actually
> being used for n32, so neither kernel nor userspace actually used the
> broken definition.
> 
> >>> + * - the big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
> >>> + *   sh-be, and arc-be use the low/high layout
> >>> + * - x32 uses the same binary layout as 64-bit x86_64
> >>>    *
> >>>    * Pad space is left for:
> >>>    * - 2 miscellaneous 32-bit values  
> >> 
> >> That pad is 64-bit values for 64-bit kernels
> >> (and you might be changing it for n32 (which matters) and x32 (which
> >> probably doesn't)  
> >
> > Right. I should change this in a v6...  
> 
> In practice we can only use two 32-bit values for any portable
> extensions. In theory we could use a 'long' or a pointer.

What to glibc and musl have for the pad?
The kernel shouldn't do a RMW that goes beyond the end of the user
structure - if you are really unlucky it might break something. 

> 
> >>> @@ -25,25 +29,34 @@
> >>>   
> >>>   struct msqid64_ds {
> >>>   	struct ipc64_perm msg_perm;
> >>> -#if __BITS_PER_LONG == 64
> >>> -	long		 msg_stime;	/* last msgsnd time */
> >>> -	long		 msg_rtime;	/* last msgrcv time */
> >>> -	long		 msg_ctime;	/* last change time */
> >>> +#if (__BITS_PER_LONG == 64) || defined(__mips64) || defined(__x86_64__)
> >>> +	__kernel_long_t msg_stime;	/* last msgsnd time */
> >>> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
> >>> +	__kernel_long_t msg_ctime;	/* last change time */  
> >> 
> >> Any idea why those are signed?  
> >
> > No idea. Seems historic.  
> 
> The reason is that time_t is signed.

I guess it doesn't matter unless you set the system clock to 1960.
Splitting signed values in two is a recipe for bugs.
Especially since the static checkers (and clang?) don't like you
using shifts (in either direction) on signed values.

(I wish they wouldn't, it is only a problem for non 2's compliment
systems (which I think the next C standard requires and I don't think
gcc or clang support), and cpu without a sign replicating right shift
(nothing I know of for the last 50 years). Next they'll be warning
about memset() of structures containing pointers because NULL need
not be the all-zero bit pattern.)

David

> 
>     Arnd


