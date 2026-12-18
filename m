Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD5B606A333
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 13:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXfeUiGI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrT4M1krBz3bpW;
	Sat, 19 Dec 2026 00:28:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::336"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797600499;
	cv=none; b=WJ0LL6cFak1Kxj4S4tnVXQpNSZ27URm0sUTDTYMC5s8ZabEItjJIFK7sYXq6q7bjxjKDMpsRTCuI2YEXDhCjJdrlZ2wWFh5xw5pi2mxFEa/b4ZGtuGVyydTF7LrRo7jApJBluy0Nmz+nYqeMeSaixD+Vaw5kJ1ZDcXgEBWV15zjkke0aTpdHlm23wkIwXG5gFIux4OTVN6uCh0JwDz9uLs8Yaba6v1b9YnMuvC3p4NeMpncwwkp8zbbf7DqmT7H8dt7ksEonZ1GvgcZ9uq731CiKaErFZsl37gzmwL0S3lcisO337erl6CByugBslTCqHTtZ1CwrAsxu1l18eERELA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797600499; c=relaxed/relaxed;
	bh=lodZGZl2iKwDv53ecmjcW3yDk6+sU7bjCxSMblQe9q8=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=hUeBEJz9M5XDW+lUz0xFNnF9QjB5nLLSfG0iLGk2Wy08vy5zngoRmgq8LxPUpiS8i24zAv18/Utz3G+tSeyVr4oKbwiwMa03+DNYY7sMXBxJgysnVQ61lTN3GPoPUhcclbFkOMtlOYrNWNOuu8Np8ryi8gH8hJV8c69xaDmC09Y5dWmxl/IY3J1XnX4Xc+Kkjr5lQUD6C3AFpZrnvpVPqmXjJ7bq2WBbo6Qfr59fSd5WTNenfV84dcg9QSTFmZha8mzeAX+oz9GVfb6TCVMT7hh5BMlMBJCDUIlW50G/dvhFy11CekZo8ZbMeD+F8jHe3boc+x+xXCR+Fv2ZJvriXQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXfeUiGI; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXfeUiGI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com [IPv6:2a00:1450:4864:20::336])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrT4K19jdz3bpM
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 00:28:16 +1100 (AEDT)
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so19579855e9.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 05:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600493; x=1798205293; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lodZGZl2iKwDv53ecmjcW3yDk6+sU7bjCxSMblQe9q8=;
        b=QXfeUiGIV3LNsdvPocqbecJ4xF8kszObUXmK9TM8H5ogCrA1hXeI+5i6I+o8orUyfR
         2UjZaQE9wALBOIO4WnQHY9ZKHB2a1uVTx4PMDW7Ti3/4J8sLo4uiM8zSV2GnNNL/uhND
         qwMVfeeoqpHvLA89medanBW81yKfSwt/6Rda7PioUnORGJL7/+LgkWowLLJ9PF7ZzrmA
         lVii70rI3GUXRJPkjWxPSK+Vxrq5DTP8d+JtWp3FW41ZJ3jBHMsbv1cxxXtFoIM9Q4fk
         wqcERVq8sN3yuWc75/ieCNOMY6Z8LcVnsBEjVs3EjikZxYDGH5QqqnIjbfJQrHM3M0bN
         4AYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600493; x=1798205293;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lodZGZl2iKwDv53ecmjcW3yDk6+sU7bjCxSMblQe9q8=;
        b=zm7Tl6u0yPqS1qC8AAUlBkasS4WUVuQ2PoQGYQAth6Pf/lXCEA61XzkXQmBnO+XBR9
         JEM4hHuSsHfFA4t7C1fbxx2p1NqSKElAXejMc5054dCSrbGzJumZbYyju2oaRmOuIKJP
         wrdZGo2trkGukMXY/AstKeA0Su6RP8aVfEQEfIitR7vGwAjnyTD0fhpvrR5RlZRkjNxi
         yW+IDw4pkydnGZYN7VYg4eNKvAFj/qqUwtwx2iKOErgtnG7RQoVCfhTXcyFUzZ0aHLkp
         tlTR+j3oQEmQRKBLZaq+uH6+iNmI8lESYZ9Ai1jvt1d5fwkAHRmQe3iEwO3OBSfMMWC2
         7dSw==
X-Forwarded-Encrypted: i=1; AL+hErEzKeuW808ctzKlLoLC9T3iMcXoAJaVKTo6IX8JRizpZ+3InE82LyFtYRDjZDG7bNjNhhkfEt5Jh1YQHOc=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEgQcf4aec8ZtC8q8DNCiPc5YyaewlyWFvUK1BL1SSx6aXKy37C
	BoyThsYxuIijCU+ur8KNeCiAC2zB3SI+3RypU5u2dIHTIQvzEW2WZ4vt
X-Gm-Gg: AZFdTZdeLvr0E25O4IDc9NVEZi+7BmrJbhJSLpvIvK3q87ZYKOgpw04qrs7BthA8Dfk
	xPtGANVXYYavnuvNzTmi98faV8jJXCSX9TAPxOognhqqlIw844Pubn6GWofetfn0jG1gZH+cGIz
	xRzO6o0lXaqk+kVPd1ALQamXcB4qgCPGLdM9Usz2WvS6J6UtGhoGZWvCanK6xNvAnn+Xv3e3c27
	VP280EheiKY/OUDSwyPfheQGvTJszCjnDYVj0WaSy5Z+Ff79RQ9UQjrMy4vZuo34Ry9Uf6A0e+S
	nhQ3tLjsWIg/R+iVK2hjV74nMK9MBVLEgE4U7tATUMZMvIBD9xBm1C9akfI/09Wmzcry1BMCsbb
	NyJMG3T70FAI22Xap68AUpx6gzn4SOz6To9VPDavghXZufmsDvl/BqxDPjWx4nk6Ds5GlIkoWx7
	5iT9r63JvpM2/5PX95WDA/DkT6z2qJXmen2BtGAcWqZSO1iFJx8TW/q2sgOevJIZytKzafjSCho
	Luq3dOd36WLAInVSNlbMXyIM6/C9geUexI3N6oduxZ0ExLavpKUTrvgToO73+mspZCJBnpu6RDI
	PDWhCevJx8uSAUUyqL5BO73ePTfPe8jpn193H2gTL4f3sjTSXVW6oTi3Ljvw+zkLUzC0QUCy2bA
	6f08RdNlSnIM=
X-Received: by 2002:a05:600c:3b8c:b0:4bd:9417:dc50 with SMTP id 5b1f17b1804b1-4bd9e0b49f5mr86081705e9.15.1797600492984;
        Fri, 18 Dec 2026 05:28:12 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaeaasm236234735e9.10.2026.12.18.05.28.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:28:12 -0800 (PST)
Date: Fri, 18 Dec 2026 13:28:11 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Helge Deller <deller@kernel.org>
Cc: Max Filippov <jcmvbkbc@gmail.com>, linux-kernel@vger.kernel.org,
 sparclinux@vger.kernel.org, Chris Zankel <chris@zankel.net>, Arnd Bergmann
 <arnd@arndb.de>, Geert Uytterhoeven <geert@linux-m68k.org>,
 linux-mips@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-parisc@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>, Thomas
 =?UTF-8?B?V2Vpw59zY2h1aA==?= <linux@weissschuh.net>, Andreas Schwab
 <schwab@linux-m68k.org>, Helge Deller <deller@gmx.de>
Subject: Re: [PATCH v4 1/7] uapi: Fix struct msqid64_ds for big-endian
 architectures
Message-ID: <20261218132811.70a09a6a@pumpkin>
In-Reply-To: <20261217203946.4540-2-deller@kernel.org>
References: <20261217203946.4540-1-deller@kernel.org>
	<20261217203946.4540-2-deller@kernel.org>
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

On Thu, 17 Dec 2026 21:39:40 +0100
Helge Deller <deller@kernel.org> wrote:

> From: Helge Deller <deller@gmx.de>
> 
> The comment for the msqid64_ds states that:
> "On big-endian systems, the lower half [of the 64-bit time entries] is
> in the wrong place."
> 
> This is wrong for some big-endian architectures which have an own copy of this
> struct and store the 64-bit value at the correct place in high/low layout.
> 
> Drop this statement and add an implementation for 32-bit big-endian targets,
> so that upcoming patches can drop the architecture-specific headers and switch
> to this generic header instead.

Would it be clearer to use _u32 and _u64 rather than __kernel_ulong_t
for the msg_time fields.
And/or test sizeof(__kernel_ulong_t) == 8 instead of __BITS_PER_LONG == 64.

> 
> Note that this patch does not affect 64-bit architectures since they continue
> to use the 64-bit "long" entries.
> 
> Signed-off-by: Helge Deller <deller@gmx.de>
> Cc: Arnd Bergmann <arnd@arndb.de>
> Cc: TAKANO Mitsuhiro <takano32@gmail.com>
> Cc: Andreas Schwab <schwab@linux-m68k.org>
> Cc: Geert Uytterhoeven <geert@linux-m68k.org>
> Cc: linux-mips@vger.kernel.org
> Cc: linuxppc-dev@lists.ozlabs.org
> Cc: linux-parisc@vger.kernel.org
> Cc: sparclinux@vger.kernel.org
> Cc: Chris Zankel <chris@zankel.net>
> Cc: Max Filippov <jcmvbkbc@gmail.com>
> ---
>  include/uapi/asm-generic/msgbuf.h | 57 +++++++++++++++++++------------
>  1 file changed, 35 insertions(+), 22 deletions(-)
> 
> diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
> index 6504d7b741ce..fedbce3e6737 100644
> --- a/include/uapi/asm-generic/msgbuf.h
> +++ b/include/uapi/asm-generic/msgbuf.h
> @@ -11,13 +11,17 @@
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
> + * - x32 uses the same binary layout as 64-bit x86_64
>   *
>   * Pad space is left for:
>   * - 2 miscellaneous 32-bit values

That pad is 64-bit values for 64-bit kernels
(and you might be changing it for n32 (which matters) and x32 (which
probably doesn't).

> @@ -25,25 +29,34 @@
>  
>  struct msqid64_ds {
>  	struct ipc64_perm msg_perm;
> -#if __BITS_PER_LONG == 64
> -	long		 msg_stime;	/* last msgsnd time */
> -	long		 msg_rtime;	/* last msgrcv time */
> -	long		 msg_ctime;	/* last change time */
> +#if (__BITS_PER_LONG == 64) || defined(__mips64) || defined(__x86_64__)
> +	__kernel_long_t msg_stime;	/* last msgsnd time */
> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
> +	__kernel_long_t msg_ctime;	/* last change time */

Any idea why those are signed?

David

> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> +      defined(__sparc__)    || defined(__hppa__)
> +	__kernel_ulong_t msg_stime_high; /* last msgsnd time */
> +	__kernel_ulong_t msg_stime;
> +	__kernel_ulong_t msg_rtime_high; /* last msgrcv time */
> +	__kernel_ulong_t msg_rtime;
> +	__kernel_ulong_t msg_ctime_high; /* last change time */
> +	__kernel_ulong_t msg_ctime;
>  #else
> -	unsigned long	msg_stime;	/* last msgsnd time */
> -	unsigned long	msg_stime_high;
> -	unsigned long	msg_rtime;	/* last msgrcv time */
> -	unsigned long	msg_rtime_high;
> -	unsigned long	msg_ctime;	/* last change time */
> -	unsigned long	msg_ctime_high;
> +	__kernel_ulong_t msg_stime;	/* last msgsnd time */
> +	__kernel_ulong_t msg_stime_high;
> +	__kernel_ulong_t msg_rtime;	/* last msgrcv time */
> +	__kernel_ulong_t msg_rtime_high;
> +	__kernel_ulong_t msg_ctime;	/* last change time */
> +	__kernel_ulong_t msg_ctime_high;
>  #endif
> -	unsigned long	msg_cbytes;	/* current number of bytes on queue */
> -	unsigned long	msg_qnum;	/* number of messages in queue */
> -	unsigned long	 msg_qbytes;	/* max number of bytes on queue */
> -	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
> -	__kernel_pid_t msg_lrpid;	/* last receive pid */
> -	unsigned long	 __unused4;
> -	unsigned long	 __unused5;
> +	__kernel_ulong_t msg_cbytes;	/* current number of bytes on queue */
> +	__kernel_ulong_t msg_qnum;	/* number of messages in queue */
> +	__kernel_ulong_t msg_qbytes;	/* max number of bytes on queue */
> +	__kernel_pid_t	 msg_lspid;	/* pid of last msgsnd */
> +	__kernel_pid_t	 msg_lrpid;	/* last receive pid */
> +	__kernel_ulong_t __unused4;
> +	__kernel_ulong_t __unused5;
>  };
>  
>  #endif /* __ASM_GENERIC_MSGBUF_H */


