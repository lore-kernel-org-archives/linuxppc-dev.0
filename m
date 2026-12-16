Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F3D606A322
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 07:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4U9JSFL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq5Y93vCZz3cM8;
	Wed, 16 Dec 2026 18:45:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797407101;
	cv=none; b=N9SXJd63NLZBICLeYo+o17iSMsYyYq0+xgDsWbHxXgRpX7fZhhSANB0qqu+W7+ThDFMqYROhI5T6WNKY0mnOpV+LT3mgReMQptGrkhjOy2XdCJ52L+BgsMjFD4yKVANjjV+5YlVEaZC+937n0AuJ9xoNjMDCgKMHMbJ1POscCupZoMFIVzH69bprgNWNynSM6Rw7RJiBjoV1CMEylpLfthSRxwUfyYCnbe1aGyI1oBXi2QhRPnEKcAUDaCvr+1hlujN0XsNenQmac1cFQJI1/V2tW1dme3ace8fRWuGolPRXzAx8MZudPJJsvd6wtB68z+L15wXab+5IBvxO4SbJjg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797407101; c=relaxed/relaxed;
	bh=Vx8Wx0ELTLewps65MRqpUqrB7ZLYZb9myGb7gmPCskU=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=JDw6EcfEWm4YExkDuvVVrqtvIEM8cWPSGnpQPKeY32TSeFlk8lctKKEBGu+52bNHgvut3NiXm6ReKrD81L3P83ssQ3V2cJMRkcO5uFtVqhzcSYezAuJtl/kfBixSlBJtW/+Vqp1hhXjmyMPcQRb9gl722xLyViOiyVrK1F9mKOTDHfFtU8hASTAdjuwwjQ0HZ5fj+cGMZm0uBn5xW8B/y1Fi+REZRRsdOF6FxwzBFXswPdoTQ7GcXfNPRCp0DYAKCwR0hbyNDh501s44rCxlQH4g7eH8zoqCOnjc6SXDNt+/hz/5LDB7WGr1Syj9PHc4a2k7FY/Gjzw4ykLdQjZ7RQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4U9JSFL; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4U9JSFL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq5Y83gvYz3cLj
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 18:45:00 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D3A6262257;
	Wed, 16 Dec 2026 07:44:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D0FF1F00936;
	Wed, 16 Dec 2026 07:44:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797407097;
	bh=Vx8Wx0ELTLewps65MRqpUqrB7ZLYZb9myGb7gmPCskU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=R4U9JSFLGvqcyOw50Nv2w+otoKh1L4sq7aX4EUuecfeEfl+AanH0fMrU8g2fqPUIF
	 sVA/ZQ/jPihcbG75ifl4M7QNhBQZDmgCqoe69QI69tVq2XitXD8XsLomfy+UtR3lTs
	 o1PZodLp8kfXtPQfDtUyas5SoXL5p2/f4wwChEqDyrj51AS3A6xXoK/kAw3HcGIE2c
	 1YfDEF/9KVzGPQaPiUabznYmOTfapiGWRUxwbBwA/7F2apUMJYYGkKkVbE6b5Pd3fi
	 uNQpCSH8QKUlB5EoRNf3IrcTpSOJqGAp9iS+WeDKZbkc7xL97AAJl0EcOKO1pgmvCo
	 zUgw+Z9G8Fylg==
Message-ID: <7e53a5d9-a383-484e-9706-d074a711de59@kernel.org>
Date: Wed, 16 Dec 2026 08:44:53 +0100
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
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20260710-powerpc-vdso-install-v1-0-3015af1aa354@linutronix.de>
 <20260710-powerpc-vdso-install-v1-1-3015af1aa354@linutronix.de>
 <9bc010cf-5160-4c20-b34f-93ca40d044e2@kernel.org>
 <400691d2-a96a-4b40-92ce-c997bf825396@message-id.t-8ch.de>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <400691d2-a96a-4b40-92ce-c997bf825396@message-id.t-8ch.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 16/12/2026 à 08:18, Thomas Weißschuh a écrit :
> On 2026-12-16 07:28:41+0100, Christophe Leroy (CS GROUP) wrote:
>> Le 10/07/2026 à 08:14, Thomas Weißschuh a écrit :
>>> From: Thomas Weißschuh <linux@weissschuh.net>
>>>
>>> 'make vdso_install' can install the unstripped vDSO files,
>>> so that they can be shipped to the target system for debugging purposes.
>>>
>>> Add the necessary variables so this also works on PowerPC.
>>>
>>> Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
>>> ---
>>>    arch/powerpc/Makefile | 3 +++
>>>    1 file changed, 3 insertions(+)
>>>
>>> diff --git a/arch/powerpc/Makefile b/arch/powerpc/Makefile
>>> index a58b1029592c..78112e032c50 100644
>>> --- a/arch/powerpc/Makefile
>>> +++ b/arch/powerpc/Makefile
>>> @@ -391,6 +391,9 @@ vdso_prepare: prepare0
>>>    		$(build)=arch/powerpc/kernel/vdso include/generated/vdso64-offsets.h)
>>>    endif
>>> +vdso-install-$(CONFIG_VDSO32)	+= arch/powerpc/kernel/vdso/vdso32.so.dbg
>>> +vdso-install-$(CONFIG_PPC64)	+= arch/powerpc/kernel/vdso/vdso64.so.dbg
>>
>> In the previous version [1] you also had a line for CONFIG_COMPAT.
>> Any reason for this difference ?
> 
> It matches the kconfig symbols used in arch/powerpc/kernel/Makefile.
> CONFIG_COMPAT already selects CONFIG_VDSO32, so this is shorter.

Ah, right, I missed that in first patch it was CONFIG_PPC32 and now it 
is CONFIG_VDSO32


Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>

Christophe

