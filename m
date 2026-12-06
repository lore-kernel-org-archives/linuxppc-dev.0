Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1121606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sun,  6 Dec 2026 10:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NV1XgYAZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jj2Ck5Zbgz2yCS;
	Sun, 06 Dec 2026 21:53:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796554434;
	cv=none; b=Fje8th1UKarfc1LhDd+yUQ69QEAcfsU6nhuVVvr1owgrhs7DlwJbLGN4dC9epf18+IS1bzTRu86yw7hLtL2VWX46agc6iK6KxtRZS/9nTjkD2raZgOJHshg12PDj7cZDZ1zBG3KmJxQJumZ4mfTFeKv1IBcDqMaYGlL1G9RbiBg/gc9h6z7BAJzf/bYVyz3WbPDwqe8wIZSgBkoUsHYpLTUzr6TEsXSb/DxmT/s5F/e/v+sabFeLjXMLwwQojsley3x5XI3f7nNkyPWfyxahEQudKWuqhjWQQrIM/77ncZk4yOxcKv7vtbvsYcnIwSd+aFiyns/ZZ9mdM7BKcKEPVg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796554434; c=relaxed/relaxed;
	bh=JyX/xj2lUr+lch9IDf/kXmqPHzV8udf5CHF5D30G3OI=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=dT/MORqboE9O9R+avBHo200ginu73F+++0KmxzMudxyhYLSqNj/o2yBSKjkd1AST1Ie7AxHzdJzcYZ6nOZYVT3EJqsOTuQsnlcRbXpS274P1oFRrRykPsvn7W69JIM70NrUsAxnWW2ZkyIevIjXxx0qFsMZnj3d8dOEDMB9zD8xUmPYG/s5Jkfjl0LQIdHyXKV1bwatDKI3zw+arF15tIAxSs6Ar7N+XP4TFvEF/jl27i3BqpuHwHiyqhXtnNotQRZiMC2RO+rSMEQHZjNwxTaL4PYzbvVx/GXCmagH0cIGNWm57o5VcaZHGbZnYA7V1jQfC9Sw3HXI1LQnz4lls2Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NV1XgYAZ; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NV1XgYAZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jj2Cj5Ycbz2y2B
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 21:53:53 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 36AA244246;
	Sun,  6 Dec 2026 10:53:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63E451F00A07;
	Sun,  6 Dec 2026 10:53:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796554431;
	bh=JyX/xj2lUr+lch9IDf/kXmqPHzV8udf5CHF5D30G3OI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NV1XgYAZ6oc8VXFe4GjqkN9XBomF+d22RyBYubdUmNCxsG1IPAXuVX6q5UJfa/qTz
	 yokLpKN1yeSH3MsCDS3lXRitx3TTyKjHxMqlIC7Fu5x0In0vYlTyQYzLaF3IhxWNaO
	 nXrIMSqOUMzsG/h9pfqw7e5It3NH4m46Vq60ZslpAZdyBVXE093hv0O2s+Rec3PCfv
	 aI9ZCUcTlEt6pcVBOQIV942NJqHERoYRNz+oUiJB2tRhGhIUxsiKhqH4N719Jd2QfY
	 TFjXzaiSDktH0zLCIbdMf4XwQjHoAn2Aba6co8yFYpIMOImFUjqpxAswL4zKfFuvXU
	 rPF9QefYICr8w==
Message-ID: <9097026f-4429-4294-955c-abc6ede5277d@kernel.org>
Date: Sun, 6 Dec 2026 11:53:44 +0100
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
Subject: Re: [PREEMPT] Kernel panic - not syncing: stack-protector: Kernel
 stack is corrupted
To: Damien Stewart <hypexed@yahoo.com.au>,
 Christian Zigotzky <chzigotzky@xenosoft.de>,
 Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
 Narayana Murty N <nnmlinux@linux.ibm.com>, maddy@linux.ibm.com,
 linuxppc-dev@lists.ozlabs.org, mpe@ellerman.id.au, npiggin@gmail.com,
 linux-kernel@vger.kernel.org, msuchanek@suse.de, harshpb@linux.ibm.com,
 gautam@linux.ibm.com, amachhiw@linux.ibm.com, venkat88@linux.ibm.com,
 "R.T.Dickinson" <rtd2@xtra.co.nz>, mad skateman <madskateman@gmail.com>,
 Christian Zigotzky <info@xenosoft.de>
References: <c485c31c-1330-4be2-bb95-447cefa82c1e@linux.ibm.com>
 <4FED0F6E-890F-4482-99F3-39D7520C48FE@xenosoft.de>
 <00f8e9aa-c3ec-1911-d81f-291d3c6ae8f0@xenosoft.de>
 <fb22e9be-3d8d-4849-b191-d004f9b6c457@linux.ibm.com>
 <c7636032-b541-4ae9-b3b6-e3bf6fcec143@xenosoft.de>
 <2abc8e2a-66ad-42ba-8dd5-cf82138b620e@yahoo.com.au>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <2abc8e2a-66ad-42ba-8dd5-cf82138b620e@yahoo.com.au>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Damien,

Le 06/12/2026 à 07:25, Damien Stewart a écrit :
> On 25/11/26 3:28 pm, Christian Zigotzky wrote:
>>
>> It is very difficult to figure out what the issue is because it occurs 
>> sporadically.
>>
>> Cheers,
>> Christian 
> 
> 
> So after reading info I've found I'm sure it's due to the same issue 
> that has plagued PPC64 before. I've examined ASM code and found the 
> compiler is caching register r13 into r10 in the 7.3.0 kernel build 
> which I found corrupted the canary. So it's reading off a stale PACA 
> pointer, yes, that old canard again.
> 
> The cause looks to be no static TLS register on PPC64 so the volatile 
> PACA is used instead. The problem being the compiler doesn't seem to be 
> aware the PACA is volatile so any preemptive move switching a task can 
> change it. In that case I wonder if the current PACA should contain an 
> extra pointer that is always guaranteed to hold current task context for 
> that CPU.
> 
> 
> So GCC version 9.4.0 and GCC version 10.4.0 are known to cause it in 
> compiled code. The bug is rather annoying as the source code looks fine 
> but machine code generated by certain compilers producing unstable code. 
> The GCC option "-mstack-protector-guard-reg=r13" should solve it. Which 
> option CONFIG_STACKPROTECTOR should enable. But, only for later 
> compilers. If an earlier compiler must be used, to circumvent any other 
> build or code issues, then a clean patch to tell the compiler r13 is 
> volatile looks like one solution.
> 

Can you provide more details, like the disassembly of the function where 
you suspect the use of r10 being a problem ?

What do you mean by "Which option CONFIG_STACKPROTECTOR should enable" ?
STACKPROTECTOR cannot be selected if the compiler doesn't support 
-mstackprotector-guard-reg=r13,  see commit bf6cbd0c87f3 ("powerpc: Fix 
stackprotector detection for non-glibc toolchains") and commit 
06ec27aea9fc ("powerpc/64: add stack protector support")

So with older compilers you just can't select CONFIG_STACKPROTECTOR 
because powerpc doesn't select CONFIG_HAVE_STACKPROTECTOR in that case.

Christophe


