Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8612C606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 13:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FK4CuViw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtJqz1RZhz30Wh;
	Tue, 22 Dec 2026 00:23:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797859439;
	cv=none; b=VAnePnjALrh9e1Idl0ucZNnuaw62/PO7ZZf51OyKVsbcJkvkSl+DLOG8SHMzjEYhlEcsRXl9Bdz3Qb12rpXo079sVbVjn7fLGOHbtmLbF4lmjtzAscEHRiH2AESyo83g74c29nbV8nWwrKubkcy9QxUG9His/+NYLdK50+FOKXrmw3DFM5ArrperzjKM+SxFSTlQaAXPsrdrcUyYFCOZjOGKVFURIw+bZUFbxdN4Zs/vAL4L+O/SBnOqCRj4tl4CGm61wgp9BpWVm1We+L0+wYSNBMZbsIgy0KJV/VOx3Gk6p03i4urYzBHQzzlth/7iD6lhAKtdjNIq5kejqh7Etw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797859439; c=relaxed/relaxed;
	bh=yUBGOwOa6bDjMfw4brobN5VY5ZDajoL2aGX5MYB3xpw=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=XwsDpeWwYwPfoCu//KkhGvHc05QoAMtnzvPMiTvUMB1hFh5UuzYahNW/+Yr4lCuN+tANL56QQYzLDOVI5UIhXXef6PEcYP2j2BCTbfeFprD4Jzj/BfgFm/FslAqE+9bGbPOxjV1jd0wC88lQCJxj3ixyQHTE23Ir4vSqodl9S19bz/5dxy1t7sLe2LdDQEFkf9pms206GxCZO9DMYkh47n00+E2Abkfzk1IB+AXqzSQI1C+uosNywmgeQbGo6MnzIp5USXj3OEOwkUtkze4aByugG641moxAUXC6a5euvd8sVpul4a8r2iYHFjc7SoPOEo0PKRsDmFY/X2L0UFTREA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FK4CuViw; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FK4CuViw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtJqy1gcVz2yhb
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 00:23:58 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 86CE761193;
	Mon, 21 Dec 2026 13:23:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBBFF1F000D9;
	Mon, 21 Dec 2026 13:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859435;
	bh=yUBGOwOa6bDjMfw4brobN5VY5ZDajoL2aGX5MYB3xpw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FK4CuViwN9JnfLdE+WIcLNhfBPOin6TM7akrGzd6jR+8Qn6WyNq/HsUIpNCxAwj0Q
	 hB5HF0MAyFxWcHlH6Nq6oFseqHt9tZuRFSABKmylyLSIMXHEXd+9OMbRP5uRh/4KTu
	 q0jG2mEHzA5gcnLxNHxOM0NWTuj44Vsfj2lChpeIDXR5zDe6SR+caPh6ZDjZLgxfZx
	 LsGV2yy6mIvPdYItP5Ajst/BytpR7TqqIO3qngzcmvfkD0b8tJJ2JppMlte1Z5hnrF
	 +nAvgc46TtUsBOXIvrpzArFtjIohrEeXM+mX/WwUrEYmZbtY3gVEmMbO1Wm1Q1ERBv
	 +F3qqadfqKVkA==
Message-ID: <f67fb7ce-ee17-4b9a-b02e-f7c751219bcc@kernel.org>
Date: Mon, 21 Dec 2026 14:23:41 +0100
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] powerpc/code-patching: add "memory" clobber to cache-sync
 asm
To: wangyang <wangyang25@otcaix.iscas.ac.cn>,
 Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin
 <npiggin@gmail.com>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <179784542787.438758.5085458909128796548@otcaix.iscas.ac.cn>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <179784542787.438758.5085458909128796548@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 21/12/2026 à 10:30, wangyang a écrit :
> __patch_mem() emits "dcbst; sync; icbi; sync; isync" without a "memory"
> clobber (unlike mb() on the error path right below it). Add "memory" and
> explicit volatile so the compiler cannot reorder surrounding memory
> operations across the instruction-cache synchronization sequence.
> 
> Not build- or runtime-tested on PowerPC hardware (verified patch context
> against current mainline).

Have a look at:
- 
https://patchwork.ozlabs.org/project/linuxppc-dev/patch/48284701fe497bb4f5bede5c55bbce9d70309562.camel@kernel.crashing.org/
- https://github.com/linuxppc/issues/issues/480

> 
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
> ---
> diff --git a/arch/powerpc/lib/code-patching.c b/arch/powerpc/lib/code-patching.c
> --- a/arch/powerpc/lib/code-patching.c
> +++ b/arch/powerpc/lib/code-patching.c
> @@ -31,8 +31,8 @@
>                  __put_kernel_nofault(patch_addr, &val, u64, failed);
>          }
> 
> -       asm ("dcbst 0, %0; sync; icbi 0,%1; sync; isync" :: "r" (patch_addr),
> -                                                           "r" (exec_addr));
> +       asm volatile ("dcbst 0, %0; sync; icbi 0,%1; sync; isync"
> +                     :: "r" (patch_addr), "r" (exec_addr) : "memory");

The memory clobber is valid, the 'volatile' is not needed, see previous 
discussion through the above links.

> 
>          return 0;
> 
> 


