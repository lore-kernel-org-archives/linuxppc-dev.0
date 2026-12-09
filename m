Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2422E606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 22:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nv6wSzp1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl9tB3Pb4z2xnh;
	Thu, 10 Dec 2026 09:46:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796856370;
	cv=none; b=BVhagGVFcEF7LQecPyibA3xsKIy7qJ+bF0i/6VCU5YLtBlXPrr1dFP73qGp0xFRGmC+wxlwiAeDIKcC8ZjQvmOMf15DZQG9QZsd9kt3lwbE4x/qawvuTGOBIFjs5Xq4/dYN98saay//FkWItDlhbCBNmk8dMH4jQRAwwmzplONW5ysWrE/DTpSKdVae3P+m8n8SuzCDGnLOuj99MyB7tHNIAl1VxriD3xcBn08lTcfMmo9FTcz14OTz0uiU6TaSR7jLAKNMVywS46+KDOg6kla56rNhO+a/8D4V3/RTPOLQOvs5E5uYAj4xwoSeNifxNRyejtPddYOcWsLfRMIOKjw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796856370; c=relaxed/relaxed;
	bh=beQ0+rXEMehN+1qQuwGmWmdGfy23ybXKpdt0nm2xSXw=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=VFLIGDN+JCQGLjdAeJF/e6M+er8U67KozMnaeKvA074UPXILAysmjVfZrVgybr2uuAdSHkJwYlrhL/WhH4tpGUdkXhva+JLJnX66pqzm0wOCfHx2GVXesrpdXoptCf1fOJDpG/QZGd61tTTBZMVBUgeh4SnvK3AJGVl9q4CLDdMZwhA0zwJMnz5EqBH7156yMZ7E1ebWLHjmr9jlVxC5bP1GFCI2p19frPbAzZjzsqn1fG+qXA0RlFZJvQdzfD5Vq4LB4jKzLp9TG8C9A6USUa8XE54eTP7f9baZmt2RJcV/ol27N+PFiOYwWRiNiaXVKRlYfPkh5XC7vcTSIQ3eAg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nv6wSzp1; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nv6wSzp1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl9t93T6mz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 09:46:09 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1AA99434AD;
	Wed,  9 Dec 2026 22:46:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A8311F0092B;
	Wed,  9 Dec 2026 22:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856367;
	bh=beQ0+rXEMehN+1qQuwGmWmdGfy23ybXKpdt0nm2xSXw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nv6wSzp1X4Z+z21NYzQE+cs/SanR7bL1DnZmU2BGFs3oAgJyzUGb5ZEO4BL+zsue/
	 r7KediaEJTqm4DfjOQqWIj2zL6QZABP0W17X+VxroyYmHIKWuqMfNQ0A5Gt4EP+beC
	 C399wTa9FN5eDx9eUBgnnG9Tg7cDfXzVtd/Zx/EwwKQSWnqGQwguyY/OcMY07uAqji
	 P12wzlclsaRKPSHLi3Wo7y8r1lqSUW9YVRCSQaFvD3UwtLuahbPEPJQhOXC2rbbN1V
	 nGtD45o+lE8yCFWobWHutokmvUbno+3nC7n9+dLOZYeNLcdpk3gmr+Qd4OOzliDHlx
	 l33fV1hNdmghA==
Date: Wed, 9 Dec 2026 23:46:01 +0100
From: Thorsten Blum <blum@kernel.org>
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
	chleroy@kernel.org, geoff@infradead.org,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/boot: avoid overflowing the bootwrapper printf
 buffer with bootargs
Message-ID: <axnaKV4FVPRtEQ6W@kernel.org>
References: <20260401160312.88459-1-pengpeng@iscas.ac.cn>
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
In-Reply-To: <20260401160312.88459-1-pengpeng@iscas.ac.cn>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pengpeng,

On Thu, Apr 02, 2026 at 12:03:12AM +0800, Pengpeng Hou wrote:
> The bootwrapper printf path formats strings through a fixed 1024-byte
> scratch buffer in arch/powerpc/boot/stdio.c.
> 
> Both prep_cmdline() in main.c and ps3.c print the full bootargs string
> with a %s conversion even though the command line buffer itself is 2048
> bytes. A long firmware-provided or built-in command line can therefore
> overrun the bootwrapper printf staging buffer while the kernel is still
> starting.
> 
> Print the command line through console_ops.write() in bounded chunks
> instead of passing it to printf() as a single %s argument.
> 
> Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
> ---
>  arch/powerpc/boot/main.c | 12 +++++++++++-
>  arch/powerpc/boot/ps3.c  | 12 +++++++++++-
>  2 files changed, 22 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/powerpc/boot/main.c b/arch/powerpc/boot/main.c
> [...]
> @@ -207,7 +217,7 @@ static void prep_cmdline(void *chosen)
>  	if (cmdline[0] == '\0')
>  		getprop(chosen, "bootargs", cmdline, BOOT_COMMAND_LINE_SIZE-1);
>  
> -	printf("\n\rLinux/PowerPC load: %s", cmdline);
> +	print_cmdline("\n\rLinux/PowerPC load: ", "");
>  
>  	/* If possible, edit the command line */
>  	if (console_ops.edit_cmdline && getline_timeout)

The overflow is real, but this is the helper's only caller in main.c and
it passes an empty suffix. I'd write the command line directly to the
console as follows:

-       printf("\n\rLinux/PowerPC load: %s", cmdline);
+       printf("\n\rLinux/PowerPC load: ");
+       if (console_ops.write && cmdline[0])
+               console_ops.write(cmdline, strlen(cmdline));

> diff --git a/arch/powerpc/boot/ps3.c b/arch/powerpc/boot/ps3.c

On PS3, the console write callback is empty, so the printf() calls don't
print anything. I recently sent a patch that removes the dead printf()
calls from the bootwrapper:

https://lore.kernel.org/r/20261105152737.359236-2-blum@kernel.org/

If that lands before yours, you can drop the PS3 hunk.

Thanks,
Thorsten

