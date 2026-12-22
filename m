Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AB0606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 21:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xiG8Ecqw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv7k849hDz30WT;
	Wed, 23 Dec 2026 08:36:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::436"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797975408;
	cv=none; b=B1A1wLGu5MY1Qh8getf8qiQWvhYl6KJoYpZY/WaeW1NvDf0rBFKbUVXjozqMfIfB5hGCYUrNTiDoUEKwSvPbDV65fniCygB5eddS1MWtzw5rMl/P1o01IPYM74aqXp+pbjBsy/8B2mH8xf0jJJBqfCI+pGPPB3XmeUumemF3t56MhPfEDU4A2GfOOGlpXhGUjyxeGCwVwb4zsXQ1+Q4g2wXN8E7K/AA94BqPrhAtish9+u3B/MCcTnJ8YofuqkTCEX0mT4K3c1/DHpEMvqWj/12IFoXgU7dWDWJTDsNDFusBPw0drjgYUzf9DXa4QyrcPJ+XMZn7xZF+7LnSDcLkqA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797975408; c=relaxed/relaxed;
	bh=JdxzvIfnFG7HwZmFRDoj1105kh+UKHxrTZA1+MM4ZGY=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=AYD05NLwEn8fqsIjBEmR6UWatkdHAta1fIllmreVfmIOtnXGwyCaEW0LZCN3xvAaUROKKkPBwGVr94jnuHTn9IviAMbWX/BS6ok7xvG2rVqW2yLTATFgHkFfyd7ZM1E8G0VcjIALI48ZUsBRZT66+FyzRHGjWihWQplOnW5ZiKd0Vw8Dld6qXdk32pgyS/c+aSX39T0C/UhCzKLPv378z2pGUI/u6ywZHCa+nKgE/scZdZ1XQ9jBm51OmLcY7L7O+SZ8vHnx5tJlF5KdByfssOX4ipmWi7teOh1DgxX4jZ17vmcQIimKXyql7qKX6AU+n85kb4NAYsWP7nFYWyP7cA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xiG8Ecqw; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xiG8Ecqw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com [IPv6:2a00:1450:4864:20::436])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv7k71fmnz2yR1
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 08:36:46 +1100 (AEDT)
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4efb90d8790so784839f8f.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 13:36:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797975398; x=1798580198; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JdxzvIfnFG7HwZmFRDoj1105kh+UKHxrTZA1+MM4ZGY=;
        b=xiG8EcqwhwqlaRy59MzNWM8768BfNEkGjpMvv1wcgaoflXtaluyeiOAr7pV+m8VRuQ
         xbhRBfMxrk/JI4roGUsfubW1b5UPZ5k59srAssFMr1PI48v1KGbXDpt+TO8NEOD2P8ym
         FleK94mt07IgHcqph+SM0vm07ucULhlLCRPimcO2mfWJm9uVjSvnetCzJ42wvfIehn9P
         qAL8jZ9o8TtRMMRO2Fw6vRxz/Fgoi9JlodqxmNPH7RyqKtCf5BDQs0hot1JErnCqTjHl
         1iHHXynBoLbTC0WRKqsEvo9PU/E9Sr5STElKWFlSdNE8s7gXLod+S9yejIOfjOuySaAT
         2tWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975398; x=1798580198;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JdxzvIfnFG7HwZmFRDoj1105kh+UKHxrTZA1+MM4ZGY=;
        b=Zh0JVyPPvNaQ2N4+kz6BlVyKRScthSa8i0Wjs1kde/8TzB5iShrV1xjfJX/aW4EKgg
         C3bZBIY6nCu8Ukuk653Lax9xIrZeTI0xJD/GTWzxjnZ8hcG97kTAaEuivUPANc8qQbmV
         BKYrq1EhK8Pb/ODLLIln92zDOnIqyaoLd7iDqL4CQb1Z+guP3XTcKGSjwavmSdaPe0gk
         8A53rwvQTUz8uq4QkUvZPI5gAM+oTeA9YD8h96jYkFKS51lTfh54amBrQiBxje8brloE
         Di4WwVTtAnB8zLDlUEVisHT1E92IQMG+ySForeyv1GxNNQNo8K74RAorj+L1PsFMlhmd
         fB1g==
X-Forwarded-Encrypted: i=1; AL+hErEPUl9Z2hE/R98zOi3c6FKHn2gdbw34ljc1ahZ8fU5Uss3QxVn9fqhLutQuK073/LDF6aLonUXqxN9Z7S0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFUF0fFJJIVFaW5riin6T4oVUKg0z3JYfJ6uRJ00Dnln87LJuCx
	p8xdZirh9fnZlKe4vKTwhumGZQ4OAhU3HMWG2A3RYkgrjioxSzde7+xM
X-Gm-Gg: AZFdTZdGIz3Sgt34uiR7c38ijuSnxWbbGRtFOpStXtPr9DJwm2VuQDMc1z8JRiTzBcA
	OiWLjGd4zTSR6lIaMpt9oGUbMfEc2MBjnhw3DClDcYEoKoqx6/Cd3uGJJtF9174InwwcZvye6lc
	uhEyGn0RfsQYa6cpq2egfaVZZF768fF9XHAjxEL36CSJDQoClHj2q0v1MVhUxzLvtfjMAHqVHV/
	2+1J3IxBNqPnL8H3q3M3r8XdTjdQCgMyx30x5KIJI3JjRsIPPHteaGkSOX4Yo7GKOVuCSRKlYmx
	+4UbC8PiEh19eQStYzAxjpkPZwJBSfxsyV779m/qcJoe34B6mv0xsNiaZSbe7Fk+ILl4gVnhfvy
	euFvwgdKQgii/AL4lXiqR0HvyNsfTlkIJblfHAUvJgcOg/gXJDVdzv8+cBrmaZ3lQ8g10hr6eXk
	7BXE7FgWziG1D53lWyY7QcBG81RBDzn9fEwe3C6DizQEuV4aBrt8NCvvd3DaD9PTJzs6XjIFTpI
	wFT+K2yPW+OdBOPJtlTtcEEJ35CrbK/oLh3FQ0GOVJDqZK5/MYV73NlGSe4gzagcud3ZlrgoWqA
	wd4yHiGFT/1I5aSRLKvlFXvDRjitDIPgqq4trt79OY1Uyo01WszMDvUQyCjtzCJmnifpfAltla9
	wUMVpaQ==
X-Received: by 2002:a05:6000:43d7:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4f00ccb5279mr5802820f8f.13.1797975398354;
        Tue, 22 Dec 2026 13:36:38 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm10595394f8f.34.2026.12.22.13.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:36:38 -0800 (PST)
Date: Tue, 22 Dec 2026 21:36:36 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Helge Deller <deller@kernel.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-mips@vger.kernel.org,
 Andreas Schwab <schwab@linux-m68k.org>, linux-kernel@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?=
 <linux@weissschuh.net>, TAKANO Mitsuhiro <takano32@gmail.com>, Chris Zankel
 <chris@zankel.net>, Arnd Bergmann <arnd@arndb.de>,
 sparclinux@vger.kernel.org, linux-parisc@vger.kernel.org, Max Filippov
 <jcmvbkbc@gmail.com>, Helge Deller <deller@gmx.de>
Subject: Re: [PATCH v5 7/7] x86: Use generic uapi/asm/msgbuf.h header file
Message-ID: <20261222213636.10762774@pumpkin>
In-Reply-To: <20261218130054.3105-8-deller@kernel.org>
References: <20261218130054.3105-1-deller@kernel.org>
	<20261218130054.3105-8-deller@kernel.org>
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

On Fri, 18 Dec 2026 14:00:54 +0100
Helge Deller <deller@kernel.org> wrote:

> From: Helge Deller <deller@gmx.de>
> 
> The generic header can handle x86-32, x86-64 and x32 targets now.

I thought the idea was to leave x32 using its private header until it is
removed.
Then the common header doesn't have to worry about userspace 'long'
being the wrong size?

David


> 
> Signed-off-by: Helge Deller <deller@gmx.de>
> ---
>  arch/x86/include/uapi/asm/msgbuf.h | 35 ------------------------------
>  1 file changed, 35 deletions(-)
>  delete mode 100644 arch/x86/include/uapi/asm/msgbuf.h
> 
> diff --git a/arch/x86/include/uapi/asm/msgbuf.h b/arch/x86/include/uapi/asm/msgbuf.h
> deleted file mode 100644
> index ac83e25bbf37..000000000000
> --- a/arch/x86/include/uapi/asm/msgbuf.h
> +++ /dev/null
> @@ -1,35 +0,0 @@
> -/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
> -#ifndef __ASM_X64_MSGBUF_H
> -#define __ASM_X64_MSGBUF_H
> -
> -#if !defined(__x86_64__) || !defined(__ILP32__)
> -#include <asm-generic/msgbuf.h>
> -#else
> -
> -#include <asm/ipcbuf.h>
> -
> -/*
> - * The msqid64_ds structure for x86 architecture with x32 ABI.
> - *
> - * On x86-32 and x86-64 we can just use the generic definition, but
> - * x32 uses the same binary layout as x86_64, which is different
> - * from other 32-bit architectures.
> - */
> -
> -struct msqid64_ds {
> -	struct ipc64_perm msg_perm;
> -	__kernel_long_t msg_stime;	/* last msgsnd time */
> -	__kernel_long_t msg_rtime;	/* last msgrcv time */
> -	__kernel_long_t msg_ctime;	/* last change time */
> -	__kernel_ulong_t msg_cbytes;	/* current number of bytes on queue */
> -	__kernel_ulong_t msg_qnum;	/* number of messages in queue */
> -	__kernel_ulong_t msg_qbytes;	/* max number of bytes on queue */
> -	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
> -	__kernel_pid_t msg_lrpid;	/* last receive pid */
> -	__kernel_ulong_t __unused4;
> -	__kernel_ulong_t __unused5;
> -};
> -
> -#endif
> -
> -#endif /* __ASM_GENERIC_MSGBUF_H */


