Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6811C606A333
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 10:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=NuK8VYOw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqnMD5ynBz3bjb;
	Thu, 17 Dec 2026 21:38:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797503928;
	cv=none; b=Adk9WN8oev0zoP3nMMgfpljpG+lhX5L0slKa7H4mcqk+sNOWgrz7upUKbRIILcu92qBfxEGk/0s9vV1NfSKlDJNJn1JPtz7KG6PMj437o5yT/9hc5U7LX6KmnJQDZMfWWMQKe0hyieMISn4OvRE9Ltp/Wk9rbccsEXWb0GlO1G/fgLJ+LVuTFdJt38Ois2ZEWaJHUrVBWIHRkp6WF/vwPuzd06rsRT3XcCquRH9P9rPBXhZi1AZby5V8xgxcMxyRcpzVYgP8Ya5voBVTGBlNvfb7M3tZ8IisiJ5YhJIaICiJNIlDPdQKUhYZlRCQQaCnF7OL3Xu1NP6Xe2jC9j6jWg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797503928; c=relaxed/relaxed;
	bh=KdWabCV5uIGuG0E6/auuRh7fYbcnZOrAS1FnsaKMAaw=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=oQHDdGwJAZ6hLWsMHnntKuzSzW2QI5VSklhHk84J3/npUJXRDs9eW6Dw6MNOcVhcbT1tO7oA+bPXbM4ukkmQvzLs8lA94MYY7eo500kLfKfYiJAxJoFeDUuROT9vVyBeJC3Q5pESBt5/C4D/rCqauN7LWAzMd+WxahC/5mnqa99+bEPKXOhzUWSAxEmsMZEfjETF8emAn8bkl6n5/amNKIpuO9tmCToJCN3HhXrQRpeMl13FgRUfMt8KWvaHxj7hQncqwwcQETO9Pw8IRzAV5ctQyBdaHCO8dQJFmLMmpY/h00OQ0vtIHk54BVdh+TavGaEzKY1Tn+E135ogNwp9uA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net; dkim=pass (1024-bit key; unprotected) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=NuK8VYOw; dkim-atps=neutral; spf=pass (client-ip=159.69.126.157; helo=todd.t-8ch.de; envelope-from=linux@weissschuh.net; receiver=lists.ozlabs.org) smtp.mailfrom=weissschuh.net
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=NuK8VYOw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=weissschuh.net (client-ip=159.69.126.157; helo=todd.t-8ch.de; envelope-from=linux@weissschuh.net; receiver=lists.ozlabs.org)
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqnMB5l3vz3bjG
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 21:38:45 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797503920;
	bh=1s5nUhG1h2rCIpZnfHBODOHvn3Yrh3IFjqgdds/8V7Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NuK8VYOwfapF0es36VR+P6PyXQGv1X0G1UrcBwoWa3DBDJeYV/SYFOWCHfVVdxPzL
	 2Sr8FlwbecXvNVwy8LguWqJD1usAsSatjIrONR5sW7ptD7RZoB5FcuXz4SEhx84Jan
	 HW84NzWxipdab/wUSgX4cVR77iRlC/hkqigZsf6s=
Date: Thu, 17 Dec 2026 11:38:40 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Helge Deller <deller@kernel.org>
Cc: sparclinux@vger.kernel.org, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Chris Zankel <chris@zankel.net>, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Max Filippov <jcmvbkbc@gmail.com>, linux-parisc@vger.kernel.org, 
	Andreas Schwab <schwab@linux-m68k.org>, TAKANO Mitsuhiro <takano32@gmail.com>, 
	linux-mips@vger.kernel.org, deller@gmx.de
Subject: Re: [PATCH v2 1/6] uapi: Fix struct msqid64_ds for big-endian
 architectures
Message-ID: <89c9b502-3014-4668-887e-0819b4b6c964@message-id.t-8ch.de>
References: <20261216213059.23508-1-deller@kernel.org>
 <20261216213059.23508-2-deller@kernel.org>
 <ayMXCEfDBdeLuNxR@p100>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayMXCEfDBdeLuNxR@p100>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Helge,

On 2026-12-16 23:56:08+0100, Helge Deller wrote:
(...)

> diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
> index 6504d7b741ce..87664cc3e909 100644
> --- a/include/uapi/asm-generic/msgbuf.h
> +++ b/include/uapi/asm-generic/msgbuf.h
> @@ -11,13 +11,16 @@
>   * Note extra padding because this structure is passed back and forth
>   * between kernel and user space.
>   *
> - * msqid64_ds was originally meant to be architecture specific, but
> - * everyone just ended up making identical copies without specific
> - * optimizations, so we may just as well all use the same one.
> - *
>   * 64 bit architectures use a 64-bit long time field here, while
>   * 32 bit architectures have a pair of unsigned long values.
> - * On big-endian systems, the lower half is in the wrong place.
> + *
> + * Note that
> + * - powerpc uses the high/low layout for both big-endian and little-endian
> + *   userland
> + * - MIPS n32 defines __mips64 and uses the 64-bit long types, even though
> + *   __BITS_PER_LONG == 32
> + * - the big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
> + *   sh-be, and arc-be use the low/high layout
>   *
>   * Pad space is left for:
>   * - 2 miscellaneous 32-bit values
> @@ -25,10 +28,19 @@
>  
>  struct msqid64_ds {
>  	struct ipc64_perm msg_perm;
> -#if __BITS_PER_LONG == 64
> +#if (__BITS_PER_LONG == 64) || defined(__mips64)

If the architecture checks are in this header anyways, it should
also be easy to add x32 support, to make the migration complete.

-#if (__BITS_PER_LONG == 64) || defined(__mips64)
- 	long		 msg_stime;	/* last msgsnd time */
-	long		 msg_rtime;	/* last msgrcv time */
+#if (__BITS_PER_LONG == 64) || defined(__mips64) || defined(__x86_64__)
+ 	__kernel_long_t	 msg_stime;	/* last msgsnd time */
+	__kernel_long_t	 msg_rtime;	/* last msgrcv time */
...

>  	long		 msg_stime;	/* last msgsnd time */
>  	long		 msg_rtime;	/* last msgrcv time */
>  	long		 msg_ctime;	/* last change time */
> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> +      defined(__sparc__)    || defined(__hppa__)
> +	unsigned long	msg_stime_high; /* last msgsnd time */
> +	unsigned long	msg_stime;
> +	unsigned long	msg_rtime_high; /* last msgrcv time */
> +	unsigned long	msg_rtime;
> +	unsigned long	msg_ctime_high; /* last change time */
> +	unsigned long	msg_ctime;
>  #else
>  	unsigned long	msg_stime;	/* last msgsnd time */
>  	unsigned long	msg_stime_high;

