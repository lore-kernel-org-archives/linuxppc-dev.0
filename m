Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D2B606A338
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 14:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5NWmyTV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrVWK6mWcz3bqZ;
	Sat, 19 Dec 2026 01:33:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797604397;
	cv=none; b=QZGzWgHTTfYV2FVyB64OzeM64aBBArjWeZHRaW5zUspp/CFqG/EUd6OdrlcV6biljqxcq0H+Eyx6EhKoCo0/9VCHEmqcafPPjcrBXiJwwTVUasdbntvAJ7uKFmKxtlMvtVIDGOeq0yBNjrYS/XdlciGsaUg2l4hzgJn7owZautzAJif/9YwBnORx3RYBwdJZr4MwedKEtPVG9WpJ+t2FIh7+MP8f7JcfaL8rQ4h0UdXoK3dL62qHreVq/Eer5N+llIBshBqN0R9GeWijBL8xtr297kSPFgod0NdsO26PQdgKpZ+SgW7FUvZV7s6imXa6QcsRGrrqHcA05PP0mRwpDA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797604397; c=relaxed/relaxed;
	bh=OiAzGHBvFAB3jXyHXDXLvNocdDSFgoVgQu8/Xaz7tcs=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=fro6SXaEai9uN4RWMKdxamDZpqEdxV17LoeReznHV0/svtryiMG6SgCmroy69StHSrjwoha9UEWNrMk1scNOIPxP5uZ6KE/Js7xqJ1KOgYKdD7l7m1zRQ/VAbZRs/2YMrFPaoQKMCRCP6YQKlJJsjzipJZCLVbTzW5wNqi2r/BH33VDhNWTYuTqrEef32NkVpL4j3PDQ5m+QYkXPdDMR/ZPyhoxPJE9IuZzi3eiZPKZDFkn8zkPA7bBROu80N+Y38K4jFEip4fsr8k0K2HsMUjfsVDcFgrmeqzPrm1RNyYgrhVuV4rSekxLVKdKBqYE/9E1tT4hnPW9VZoKU332IlA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5NWmyTV; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5NWmyTV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com [IPv6:2a00:1450:4864:20::32b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrVWH63y2z3bmc
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 01:33:15 +1100 (AEDT)
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so6171915e9.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 06:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604387; x=1798209187; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OiAzGHBvFAB3jXyHXDXLvNocdDSFgoVgQu8/Xaz7tcs=;
        b=a5NWmyTVaOycw5UuTaaxl1/2WjFlAGMJVU5G6yE0vtq5opzE6oneu6wUQnZ68K+0+h
         jUji4jcL8U6TDRpevMDrb+vZ295di7IAZhnvT+y7onse/5OONnmvJbn0DJFiMC3hj+kZ
         qLnRH0UqDyPUUma2EPxmin3R18C9YQ6WmcgHwIhL+UNjw+U4tcAIB2897G5muZ9yrcXW
         eqn8Yo9XZk73RbpmSPkSPSbDZI4pwwf0Vjkcrs5eq1oRfGAFQkVyAYzFILuo5eycdPEY
         7i6V7GlKwWut4G1J3piOTelLmQPTLxu60L/HRUVUzZrfHf+QHlbJWMcbUlvbUevvfyUP
         Rg2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604387; x=1798209187;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OiAzGHBvFAB3jXyHXDXLvNocdDSFgoVgQu8/Xaz7tcs=;
        b=mAUyV3yhwkJY/9YZg5l/RyuPJ7o6isDI9pXOwF/hyHWd5oDZElutVHeHgP4KU9Gzh3
         wP+LdpaZpsOo11BPljT9/tD3Bhku0UbQwkuYrkz2qDQ5oPy0lmLQNzKWorZfE/VP5wHV
         yBXsSNMJn8IXscUD4x5t9uYqE3evB8HzbMst+9b4AjlufhxBCI4LWuojzg5VbZrkUhrL
         fDs4NKUZ3qLIciNqr5+orJLGVmzDdbTno3HNxIvqOwnG9iH7ieVbJalaoGmaLl5opoGi
         aXS7MaMMCrdKXdw5Rb6MuSCKFA085LGUuVg3eh2K7ohd4wW6V5ZR/aKPcPm4FQY+YQ7f
         IYgw==
X-Forwarded-Encrypted: i=1; AL+hErGZ/c6qEhP60xkeMZlnIcxGXiU4DX/+y/R/CU6qv3ZrlzhypcqDriVN6Tr9XlNmCHdgjdbn43BvzslSj50=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEP8dEBKmwX5j4sYa6xxOrWgR0cdjhyGEcE6fK+YG8MPty0+TlT
	LYKCYx83YDvfx91U4hOAAr8MkmvsGL7aJ8lbELZbkB/G714/BIuzyoyM
X-Gm-Gg: AZFdTZeC5kiXjM4IFT0awuN6hwi+E8FZuu6MSF/NsstD3efc6nSnsn/MRZoQRKMVIaF
	YOi34NOng7E/biAOiq4ZRYgs3+7h5Zh6JsCffKOqQZW07Hu4ZyxbYYqOv84YeLgYHjnhkdAFGIC
	8kUhDPM/37N6LDL+bSq2kusLjxvNPoIBVJIT7c9lMMXS5KgehmCMPULa7OShr9zOb8sWkLv+YTF
	+pFMln1b+rMMFUwTLeCeOcCE5XbgQfwaH2yW+r8qwHwrRxhuG2wa3mDkIGklWbQnwxqEuFx37wu
	V00fQczsOTJYUnKLipcQSqiFtOOoBm+lRPrBJa6UTzJ5q81GmXid9qJxtGZzSqK0sT3RVyPskFp
	+r8nM95cEXihTcfby3zJXzXhkj4Lee1X+5MKs0TPqjfGWsU9Ffvh37KgTcjaV5lbS7qOxTM8+I7
	/w92rIgUWwGEBOIizY8KyslQAVOlG9HFdche6eNNAylq21uaSkRZN83YU1AiUDpjpaWswOMZL2j
	0ZJ6Ob0Clxm8qGNoe580ZSnLip7vDUP1DUIvgI94c2DOdzMaO1ss89jJkCzCTPD5a+9DUTiYWt5
	rjiKEbIMG//i21P/0pbkQwnAe4TUr23ukjJJfElxNTeweUm4l4p1VLEw1UfccnfQXdFYnkIgy0L
	akvP3FdhFGK3uxTVEw5RNBml1WMty8zq7
X-Received: by 2002:a05:600c:3b27:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bdadde7468mr1780625e9.11.1797604387359;
        Fri, 18 Dec 2026 06:33:07 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm286874965e9.1.2026.12.18.06.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:33:07 -0800 (PST)
Date: Fri, 18 Dec 2026 14:33:05 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Helge Deller <deller@gmx.de>
Cc: Helge Deller <deller@kernel.org>, Max Filippov <jcmvbkbc@gmail.com>,
 linux-kernel@vger.kernel.org, sparclinux@vger.kernel.org, Chris Zankel
 <chris@zankel.net>, Arnd Bergmann <arnd@arndb.de>, Geert Uytterhoeven
 <geert@linux-m68k.org>, linux-mips@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org, TAKANO
 Mitsuhiro <takano32@gmail.com>, Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?=
 <linux@weissschuh.net>, Andreas Schwab <schwab@linux-m68k.org>
Subject: Re: [PATCH v4 1/7] uapi: Fix struct msqid64_ds for big-endian
 architectures
Message-ID: <20261218143305.7b8d3d8e@pumpkin>
In-Reply-To: <94c1a905-17ee-4ec6-be5e-5934d2cdf530@gmx.de>
References: <20261217203946.4540-1-deller@kernel.org>
	<20261217203946.4540-2-deller@kernel.org>
	<20261218132811.70a09a6a@pumpkin>
	<94c1a905-17ee-4ec6-be5e-5934d2cdf530@gmx.de>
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 14:38:24 +0100
Helge Deller <deller@gmx.de> wrote:

> On 12/18/26 14:28, David Laight wrote:
> > On Thu, 17 Dec 2026 21:39:40 +0100
> > Helge Deller <deller@kernel.org> wrote:
> >   
> >> From: Helge Deller <deller@gmx.de>
> >>
> >> The comment for the msqid64_ds states that:
> >> "On big-endian systems, the lower half [of the 64-bit time entries] is
> >> in the wrong place."
> >>
> >> This is wrong for some big-endian architectures which have an own copy of this
> >> struct and store the 64-bit value at the correct place in high/low layout.
> >>
> >> Drop this statement and add an implementation for 32-bit big-endian targets,
> >> so that upcoming patches can drop the architecture-specific headers and switch
> >> to this generic header instead.  
> > 
> > Would it be clearer to use _u32 and _u64 rather than __kernel_ulong_t
> > for the msg_time fields.  
> 
> It might be "clearer", but that would be very wrong.
> __kernel_ulong_t resolves sometimes to "long long" (u64) even on a 32-bit
> platform. x32 and MIPS n32 seem to be such platforms.

Right, but you have a test that checks for that condition.
So after:
> >> +#if (__BITS_PER_LONG == 64) || defined(__mips64) || defined(__x86_64__)

The following are always 64bit

> >> +	__kernel_long_t msg_stime;	/* last msgsnd time */
> >> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
> >> +	__kernel_long_t msg_ctime;	/* last change time */  
> >> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> >> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> >> +      defined(__sparc__)    || defined(__hppa__)

These are always 32bit

> >> +	__kernel_ulong_t msg_stime_high; /* last msgsnd time */
> >> +	__kernel_ulong_t msg_stime;
> >> +	__kernel_ulong_t msg_rtime_high; /* last msgrcv time */
> >> +	__kernel_ulong_t msg_rtime;
> >> +	__kernel_ulong_t msg_ctime_high; /* last change time */
> >> +	__kernel_ulong_t msg_ctime;
> >>   #else

As are these

> >> -	unsigned long	msg_stime;	/* last msgsnd time */
> >> -	unsigned long	msg_stime_high;
> >> -	unsigned long	msg_rtime;	/* last msgrcv time */
> >> -	unsigned long	msg_rtime_high;
> >> -	unsigned long	msg_ctime;	/* last change time */
> >> -	unsigned long	msg_ctime_high;
> >> +	__kernel_ulong_t msg_stime;	/* last msgsnd time */
> >> +	__kernel_ulong_t msg_stime_high;
> >> +	__kernel_ulong_t msg_rtime;	/* last msgrcv time */
> >> +	__kernel_ulong_t msg_rtime_high;
> >> +	__kernel_ulong_t msg_ctime;	/* last change time */
> >> +	__kernel_ulong_t msg_ctime_high;
> >>   #endif

The fields lower down to have to be __kernel_long.

> > And/or test sizeof(__kernel_ulong_t) == 8 instead of __BITS_PER_LONG == 64.  
> 
> Not 100% sure. I kept the __BITS_PER_LONG because it was there before.

If you check sizeof(__kernel_ulong_t) you don't need the architecture checks.
It is also what you actually want to know.
(Since no 64bit arch seems to have a word-swapped time!)

David

>   
> >> Note that this patch does not affect 64-bit architectures since they continue
> >> to use the 64-bit "long" entries.
> >>
> >> Signed-off-by: Helge Deller <deller@gmx.de>
> >> Cc: Arnd Bergmann <arnd@arndb.de>
> >> Cc: TAKANO Mitsuhiro <takano32@gmail.com>
> >> Cc: Andreas Schwab <schwab@linux-m68k.org>
> >> Cc: Geert Uytterhoeven <geert@linux-m68k.org>
> >> Cc: linux-mips@vger.kernel.org
> >> Cc: linuxppc-dev@lists.ozlabs.org
> >> Cc: linux-parisc@vger.kernel.org
> >> Cc: sparclinux@vger.kernel.org
> >> Cc: Chris Zankel <chris@zankel.net>
> >> Cc: Max Filippov <jcmvbkbc@gmail.com>
> >> ---
> >>   include/uapi/asm-generic/msgbuf.h | 57 +++++++++++++++++++------------
> >>   1 file changed, 35 insertions(+), 22 deletions(-)
> >>
> >> diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
> >> index 6504d7b741ce..fedbce3e6737 100644
> >> --- a/include/uapi/asm-generic/msgbuf.h
> >> +++ b/include/uapi/asm-generic/msgbuf.h
> >> @@ -11,13 +11,17 @@
> >>    * Note extra padding because this structure is passed back and forth
> >>    * between kernel and user space.
> >>    *
> >> - * msqid64_ds was originally meant to be architecture specific, but
> >> - * everyone just ended up making identical copies without specific
> >> - * optimizations, so we may just as well all use the same one.
> >> - *
> >>    * 64 bit architectures use a 64-bit long time field here, while
> >>    * 32 bit architectures have a pair of unsigned long values.
> >> - * On big-endian systems, the lower half is in the wrong place.
> >> + *
> >> + * Note that
> >> + * - powerpc uses the high/low layout for both big-endian and little-endian
> >> + *   userland
> >> + * - MIPS n32 defines __mips64 and uses the 64-bit long types, even though
> >> + *   __BITS_PER_LONG == 32
> >> + * - the big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
> >> + *   sh-be, and arc-be use the low/high layout
> >> + * - x32 uses the same binary layout as 64-bit x86_64
> >>    *
> >>    * Pad space is left for:
> >>    * - 2 miscellaneous 32-bit values  
> > 
> > That pad is 64-bit values for 64-bit kernels
> > (and you might be changing it for n32 (which matters) and x32 (which
> > probably doesn't)  
> 
> Right. I should change this in a v6...
>   
> >> @@ -25,25 +29,34 @@
> >>   
> >>   struct msqid64_ds {
> >>   	struct ipc64_perm msg_perm;
> >> -#if __BITS_PER_LONG == 64
> >> -	long		 msg_stime;	/* last msgsnd time */
> >> -	long		 msg_rtime;	/* last msgrcv time */
> >> -	long		 msg_ctime;	/* last change time */
> >> +#if (__BITS_PER_LONG == 64) || defined(__mips64) || defined(__x86_64__)
> >> +	__kernel_long_t msg_stime;	/* last msgsnd time */
> >> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
> >> +	__kernel_long_t msg_ctime;	/* last change time */  
> > 
> > Any idea why those are signed?  
> 
> No idea. Seems historic.
> 
> Helge
> 
> 
> 
> 
> >> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> >> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> >> +      defined(__sparc__)    || defined(__hppa__)
> >> +	__kernel_ulong_t msg_stime_high; /* last msgsnd time */
> >> +	__kernel_ulong_t msg_stime;
> >> +	__kernel_ulong_t msg_rtime_high; /* last msgrcv time */
> >> +	__kernel_ulong_t msg_rtime;
> >> +	__kernel_ulong_t msg_ctime_high; /* last change time */
> >> +	__kernel_ulong_t msg_ctime;
> >>   #else
> >> -	unsigned long	msg_stime;	/* last msgsnd time */
> >> -	unsigned long	msg_stime_high;
> >> -	unsigned long	msg_rtime;	/* last msgrcv time */
> >> -	unsigned long	msg_rtime_high;
> >> -	unsigned long	msg_ctime;	/* last change time */
> >> -	unsigned long	msg_ctime_high;
> >> +	__kernel_ulong_t msg_stime;	/* last msgsnd time */
> >> +	__kernel_ulong_t msg_stime_high;
> >> +	__kernel_ulong_t msg_rtime;	/* last msgrcv time */
> >> +	__kernel_ulong_t msg_rtime_high;
> >> +	__kernel_ulong_t msg_ctime;	/* last change time */
> >> +	__kernel_ulong_t msg_ctime_high;
> >>   #endif
> >> -	unsigned long	msg_cbytes;	/* current number of bytes on queue */
> >> -	unsigned long	msg_qnum;	/* number of messages in queue */
> >> -	unsigned long	 msg_qbytes;	/* max number of bytes on queue */
> >> -	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
> >> -	__kernel_pid_t msg_lrpid;	/* last receive pid */
> >> -	unsigned long	 __unused4;
> >> -	unsigned long	 __unused5;
> >> +	__kernel_ulong_t msg_cbytes;	/* current number of bytes on queue */
> >> +	__kernel_ulong_t msg_qnum;	/* number of messages in queue */
> >> +	__kernel_ulong_t msg_qbytes;	/* max number of bytes on queue */
> >> +	__kernel_pid_t	 msg_lspid;	/* pid of last msgsnd */
> >> +	__kernel_pid_t	 msg_lrpid;	/* last receive pid */
> >> +	__kernel_ulong_t __unused4;
> >> +	__kernel_ulong_t __unused5;
> >>   };
> >>   
> >>   #endif /* __ASM_GENERIC_MSGBUF_H */  
> >   
> 


