Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61941606A326
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 06:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddxN2xlS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq3sH0jb8z3cLQ;
	Wed, 16 Dec 2026 17:28:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797402531;
	cv=none; b=bL12BetzFoRxxw96HQjxR/xI48sehG30/7gBErBoRL+LkD5+wkoChoResn82bLvB7hu6LRAfy11B3w+9OBcrsw1agXAHxiET0OC2BmjYtrdPIC0ZPVvR22TReYdIvVWXQevc9lZznWTb6K6kclunqmE1PC8zvVUUlIOeCd67TsK3Ezpzg4ONgaoW3R2u9Hvo4lttlg57OHISyBL0hsfW9bSjWopVKPYB69v9spe9nbZEjjqkD0W73OUhAjcRNAceBDPmwvsqlHYdBTBs3LPScnIkK6IdgmWawBP+NMwmTXt4T2ykgnNyOyVW0+LxvbpIfTRl1USSHSwU7AUSMsBmPA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797402531; c=relaxed/relaxed;
	bh=b1Z4c8HXaGckghSom6Y+QWoruIKHPyTwAV0GMjEj0R4=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=DujG/CTTPwUBF+2gCS5SOVu/j6JycwBT5VcvJUaomjiSdNtYq2Fvh72YlaZe84iygcfso3QXJ/ZUXQjxNNw1p09n06kkesa7WiixVwTIKCLQABdyP9JTcl9/sQuhC/F0UDQWHWbx1P3GHvIEbEGPJKkjyeJH71zZhGNMhjPOOm+dwQjsrOWUFNjktSCPii53mfUhRgdIJH01prFOc4w9wfFLea8ocH9zVXdut8V5UJmT2szHt6ImiYNtiz/nDXJqMSyzetd9kxIg+nnZJkz7ekCwPD1lHTIpI7l76Zo/nFy32emptlvWtx/2YyyDQiYwG8wpyeVNbkDBjIbeYxnJkw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddxN2xlS; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddxN2xlS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq3sG2SXCz3cLN
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 17:28:50 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 05D604113F;
	Wed, 16 Dec 2026 06:28:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 033641F00936;
	Wed, 16 Dec 2026 06:28:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797402527;
	bh=b1Z4c8HXaGckghSom6Y+QWoruIKHPyTwAV0GMjEj0R4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ddxN2xlSRtsBSbTAqRjVqrJcEiWgP+/sFVXqfPTlQAz3YdE5Dv746xP6x54gFhjqQ
	 yJNnb/WL939zZHcZhT924V3JcMlgXeezdpK9Xn+TheF/nfPwnlyvFHsNyKOp7Tt1lt
	 wvWFSECxlGohPXXy6zWtmUOzAlTDvls/bUMvgDP9EKmaKYxD6E5RPEeIPkQqd051uW
	 HXfIwnfkDnD4c1XlGJ8BAa2JRqkMjctAE+uQ6qrXBIDWGTGaul/C/f6pCI5zqyNm1H
	 02GJ7wWRp/TdQCezsPWw4kzLK6efulu3UCtrAaV5sRwgQYowxmp8EUpDYt8ILCEmRA
	 xZ5IOEgogvB3g==
Message-ID: <9bc010cf-5160-4c20-b34f-93ca40d044e2@kernel.org>
Date: Wed, 16 Dec 2026 07:28:41 +0100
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
Subject: Re: [PATCH 1/2] powerpc/vdso: Add support for vDSO installation
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
References: <20260710-powerpc-vdso-install-v1-0-3015af1aa354@linutronix.de>
 <20260710-powerpc-vdso-install-v1-1-3015af1aa354@linutronix.de>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20260710-powerpc-vdso-install-v1-1-3015af1aa354@linutronix.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 10/07/2026 à 08:14, Thomas Weißschuh a écrit :
> From: Thomas Weißschuh <linux@weissschuh.net>
> 
> 'make vdso_install' can install the unstripped vDSO files,
> so that they can be shipped to the target system for debugging purposes.
> 
> Add the necessary variables so this also works on PowerPC.
> 
> Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
> ---
>   arch/powerpc/Makefile | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/arch/powerpc/Makefile b/arch/powerpc/Makefile
> index a58b1029592c..78112e032c50 100644
> --- a/arch/powerpc/Makefile
> +++ b/arch/powerpc/Makefile
> @@ -391,6 +391,9 @@ vdso_prepare: prepare0
>   		$(build)=arch/powerpc/kernel/vdso include/generated/vdso64-offsets.h)
>   endif
>   
> +vdso-install-$(CONFIG_VDSO32)	+= arch/powerpc/kernel/vdso/vdso32.so.dbg
> +vdso-install-$(CONFIG_PPC64)	+= arch/powerpc/kernel/vdso/vdso64.so.dbg

In the previous version [1] you also had a line for CONFIG_COMPAT.
Any reason for this difference ?

[1] 
https://lore.kernel.org/all/20260320-powerpc-vdso-install-v1-1-b4b551689709@weissschuh.net/

> +
>   archprepare: checkbin
>   
>   archheaders:
> 


