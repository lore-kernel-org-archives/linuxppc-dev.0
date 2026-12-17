Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A74606A323
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 13:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzWwUSn4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqrmQ71w2z3bjG;
	Fri, 18 Dec 2026 00:12:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797513142;
	cv=none; b=Oyyh0qAtWDYkANWG/34WzD+sqSqT/bagm3E4jJIgwwduR4ju4VLJl/HGBjsQQS8EcLtWkZJsy+HIkmghfHWihLMTka7dAj6r7EKMHoKB8+6GHPlHqoxP260iE3+aQBm4+eWzD6Y/PFBxT4wCxViJHXJ67IgFZDqqs6Ztm9njDGByW6j5ZrfmwAoHNYnT7uSRaFr1roZAfvqDGMbvH1Avw7cxibtJrUwE0XmUwzFgtbitY4pSruBVn68wMnhlz5qZFlslKrfG0G+1KOmXka+/I4FAX2Y9w5AfOcEYQF40W0b6GoiU4g5vozExhqpymA/FCaP4gljWBz6YE6AOXvKDVA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797513142; c=relaxed/relaxed;
	bh=NiNUua1gJDGf3xCw92bIloia5/NpnOthHUgywLgDKT8=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=IUKcVpxeHIwIgQEhnuu5td4gqUNiCfxokx7rwv6keFTftleH4lWR2MUFigoF35Q9huSAfMVuOg19aP7bovuTpKmAsferGkf3xSuw9gYbeRExMt3JKjhLE4ObAWusheG7DisUtTitTMlpJ0TsR2UAHqKb2FeYmIobOCzwIoIHHrgjA55toZQY+MARq1IRKlDb7yr3ecFUYb6DHytXVGLx91qNnqHS6KAUq9Nx+vNCaMzBlLE9YCE2WoEgmVfKNow0bEYaimscDcCNc0G7Rv7s+lF+brSJ8xdMc91YwRowH4lOAn5rZMJyoXr3CQSDK1J5c+cGLarfhbOoPmNppc8XGw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzWwUSn4; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzWwUSn4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com [IPv6:2a00:1450:4864:20::42e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqrmP3HQzz3bl5
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 00:12:21 +1100 (AEDT)
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4ec721089f9so381901f8f.1
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 05:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513136; x=1798117936; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NiNUua1gJDGf3xCw92bIloia5/NpnOthHUgywLgDKT8=;
        b=uzWwUSn4GBRXZVU3qoHrgDFCLQaj8lH+mRZg/+bNg/7JSpl4vuCP+y2oKmJFiy07r9
         VUT/mjlQSspCJCZ5gSbTOVPe7ACrd5msuP773V/a4CRyMHMY5KgWPPMLMIDb+QNsoiF8
         qBwE3e3iQHRydp94QQGLBrshiHIKkzjxrVSCskRS/aMMLjbj/XEOWdkZ2SQH0w39GzS4
         Z7+VBEVJCCVyL1P9wL9ouNhhJJYHY9OfhUZfKlZY3kBl3fNJobX1Hyl2NesOqlzd5rCP
         0eFGeuHnvBM1WPy3HEV7+os+eUU5477JtG8bVAGWSYE1zSbCsK7iA8i8i5JpbpF9ursD
         n0Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513136; x=1798117936;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NiNUua1gJDGf3xCw92bIloia5/NpnOthHUgywLgDKT8=;
        b=IcbSlnPUhjaiX7CZTuPcxM6c3tVcjnevj5kFg7fpMHr8j4SBx79vPYy2Y9kDvrv47U
         FVNpCbzssmaqnCL1K2cAY/yfyzV5kHEV+vgiHHfwpWYQir+EjsN3ox3J5HqNBY6WsOK5
         1Br1CrTwJmu/J/a3mybkCQNWbICOUrnVBrZPOo56U3E6Jjp5lUu64v5IBQK8ttmpNbXo
         YwEwKwJnCLjjwaLlapnrMb70tMrLCsLgNWEjKbi03Pfr770Mw4ZXlVPg4ICG9RZEc7Xd
         m+8I6agfFKTDTt5z7cAtTaqjobCy0Ri5AfKwDXs618alTqla5S480rMf2whikx8LIGaw
         BrFQ==
X-Forwarded-Encrypted: i=1; AL+hErH1BDM4oAGtb9JlijTZGdRGUecdcF+HV/v5HXaA3BbBQRAIFkqhr1hKrTePFx+2Ai09Ippw+K/hbgCmvls=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGs/S+1Trg/emSkHqu6MtxZx5t2ZNByTSSlBWazLUpYvdZ6w8jN
	yy3FlPqyRvWVoeQZbSBylwy6u7wL2cuH6C//7kn5R0z8xvAPC3ICt3il
X-Gm-Gg: AZFdTZf+cq4AVmO59uWnSuN0xJZXx3rYtaeEc5lnPcBydpT/RH0oWsYqTDlZQmdp6uM
	kRJqkIiCcVNdNjR2BN7fipJOk/O/7Ocybncl3JN6Aja5Xa/jQ4bSVIatt0CBuGCs5wBHbwNpcBh
	lXWWPNBZDh7wOVOZ+glWU6iI9qDpxtrvDHq6ukeT/ykKsB2ppBuijysy08ec7nNihBtg257hg7Z
	lA4YnKPoRACLwk9wXmLCpeMxih9RZJdmRsnQ2sp7LpJPKLLxJt02Vv5ChIK8BGP0ODWwbvrG9Md
	fqDCRGZRmQwVZESnElSc3grHc4nK6WAAX6lw28/uNxZJqby7vuXZ1eUWLW7oNd1c8QaGS0pEjTW
	2mW6zGmGmv5oSn/I70Ss+qK28HTf1RVqOBAkmrpf/XTGXxxrd7XUmRcDfAZ4WbSzaGyEnFFZzH9
	v41sSvnNnQ8S/0eQlbQ+nr6OvQx7PqDAyUxSYdtyqdh70H9mVoNdbmbR2s0pXps3v5rja9eMgRJ
	tVUssvqex4BXZqiPN5SZrJHZ/PXwBdftoC6A8i/ln31jie5IgOhVop26Ii9yIebaxEQVMNwCRDP
	Vy7i5SYkizvYPkuRzcR48lqBBZlBa+WYRmqtaqZTkzhbiekQzymfJWLpcOtcl5x/EupYOu1W+u+
	xQU29g5sP8yM=
X-Received: by 2002:a05:6000:2489:b0:4e3:7b17:2463 with SMTP id ffacd0b85a97d-4eb83caac3emr7030726f8f.6.1797513135945;
        Thu, 17 Dec 2026 05:12:15 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm12576981f8f.24.2026.12.17.05.12.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:12:15 -0800 (PST)
Date: Thu, 17 Dec 2026 13:12:10 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Helge Deller <deller@kernel.org>
Cc: sparclinux@vger.kernel.org, Geert Uytterhoeven <geert@linux-m68k.org>,
 Chris Zankel <chris@zankel.net>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>, Max Filippov
 <jcmvbkbc@gmail.com>, linux-parisc@vger.kernel.org, Andreas Schwab
 <schwab@linux-m68k.org>, TAKANO Mitsuhiro <takano32@gmail.com>,
 linux-mips@vger.kernel.org, deller@gmx.de
Subject: Re: [PATCH v2 1/6] uapi: Fix struct msqid64_ds for big-endian
 architectures
Message-ID: <20261217131210.0c2167de@pumpkin>
In-Reply-To: <20261216213059.23508-2-deller@kernel.org>
References: <20261216213059.23508-1-deller@kernel.org>
	<20261216213059.23508-2-deller@kernel.org>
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

On Wed, 16 Dec 2026 22:30:54 +0100
Helge Deller <deller@kernel.org> wrote:

> From: Helge Deller <deller@gmx.de>
> 
> The comment for the msqid64_ds states that:
> "On big-endian systems, the lower half [the 64-bit time entries] is
> in the wrong place."
> 
> This is wrong and does not reflect the reality.
> Most big endian architectures in the tree have an own copy of this struct and
> store the 64-bit value at the correct place (high/low layout).
> 
> Drop this wrong statement.
> In addition, add the implementation for 32-bit big-endian targets, so that
> upcoming patches can drop the architecture-specific headers and switch to this
> generic header instead.
> 
> Note that this patch does not affect 64-bit architectures since they continue
> to use the 64-bit "long" entries.

Does that mean there is some 'really horrid (tm)' code for compat calls?

David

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
>  include/uapi/asm-generic/msgbuf.h | 17 ++++++++++++-----
>  1 file changed, 12 insertions(+), 5 deletions(-)
> 
> diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
> index 6504d7b741ce..8d496ba5423e 100644
> --- a/include/uapi/asm-generic/msgbuf.h
> +++ b/include/uapi/asm-generic/msgbuf.h
> @@ -11,13 +11,11 @@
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
> + * Note that powerpc uses the high/low layout for both big-endian
> + * and little-endian userland.
>   *
>   * Pad space is left for:
>   * - 2 miscellaneous 32-bit values
> @@ -29,6 +27,15 @@ struct msqid64_ds {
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


