Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27A4606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sun,  6 Dec 2026 14:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xenosoft.de header.i=@xenosoft.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=mbrxiwX4;
	dkim=pass header.d=xenosoft.de header.i=@xenosoft.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=FQkzhQs1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jj7451bNyz2xDD;
	Mon, 07 Dec 2026 01:32:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip=85.215.255.83 arc.chain=strato.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796567557;
	cv=pass; b=XneGB3suZ/FnrStTaUR6HJ47sAhI2fSRus22Q/4umCF9LPj5yHVPkeAo4vjXBvXPMKWhxZBAuNIDQShFgDAydyD0bjaGIjXv9u9NjqN4ks6A0WQQ3Xq8anpgfCuc0Y98qluiNAUh8tJ7bmzoN+/PdCF3GnBTtJmdQ0id+N/jEPbjXu9o1sI2dsF8IECw7zJcFA6W1Nisa17MYT/SkAXx3ZktK2yddP9HKonxBzx1CKToQg2a5jUGCOFrCLvX2TQZhnh54rEI9Zh4ekLeeWWynXY/luEiDffxXxQCrVljCT0wiB7JicZrd5Fr8FH3zazuENDyuPotVNHZ+k3c1WRGXg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796567557; c=relaxed/relaxed;
	bh=5vpeEo+iSw8E5MWlnDTAOLm3HD0u+os53JqaOqgtj34=;
	h=Subject:To:Cc:References:From:Message-ID:Date:MIME-Version:
	 In-Reply-To:Content-Type; b=EejPqH6KUZUjCylGgHAeG1AYxGCEkJQ59XPMtddNg7kk4vCjKt8kkN4BweS3trVU4XmFQcfDAGiuaPrF4S87J1M9B6yJtnQI/uH7izqw/Ut7BTK0Fhl2lLAL7dqSZCSy7QCA+8ffg3sp6Q3ufZMZX8gKOhZ96YRWn4DhSNJa3ls9cutsVUiNJIvMosODtmvIR6eqnGgpAnhNVTydGcDmmrYNcodEiom0IHNmxOI+smL1/QNHhDaUvoDZMqei4ET2a7c9PkHNIODlsty6UGhjurY+EKmoTmjWKJH5P6px/9VaCI83m8o/3sLH4EIMFSghpFukuuSOLiFDBD767tYhRA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=xenosoft.de; dkim=pass (2048-bit key; unprotected) header.d=xenosoft.de header.i=@xenosoft.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=mbrxiwX4; dkim=pass header.d=xenosoft.de header.i=@xenosoft.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=FQkzhQs1; dkim-atps=neutral; spf=pass (client-ip=85.215.255.83; helo=mo4-p02-ob.smtp.rzone.de; envelope-from=chzigotzky@xenosoft.de; receiver=lists.ozlabs.org) smtp.helo=mo4-p02-ob.smtp.rzone.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=xenosoft.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=xenosoft.de header.i=@xenosoft.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=mbrxiwX4;
	dkim=pass header.d=xenosoft.de header.i=@xenosoft.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=FQkzhQs1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.helo=mo4-p02-ob.smtp.rzone.de (client-ip=85.215.255.83; helo=mo4-p02-ob.smtp.rzone.de; envelope-from=chzigotzky@xenosoft.de; receiver=lists.ozlabs.org)
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jj7402CgPz2xBb
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 01:32:29 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; t=1796567530; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=ooLovjrNeXoXvQkDtqh4PvnvcFriegaBnVjf/L+9EZf57Dt8ec4FIMQy3y4+jCGUGr
    SNpFKUwyZV0DKFxdaVQdBT5YTeN64FJBn8Cw6CvycYSgcPumv/Cue/gVKU3e2uC54cpB
    KXsqI8YgSOi8GJXbM4kCYlOd2MiLA+VxnE3zMgvKljlXZujpGUsJFBo8FP+Yrfi8afba
    qZNZ82XrlFSSbcGO85JQY5/mn2ntReT9JmWd7VyTpAWLeOkf6p+fj5VtSpyz3egaQnf2
    897ch1njELsDSjEzAnnMuvzcQNwiZuXnqjtzfHX1c5E5uXv6zDEa5pTf6HbXcQi3XIba
    owFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796567530;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:Date:Message-ID:From:References:Cc:To:Subject:Cc:Date:
    From:Subject:Sender;
    bh=5vpeEo+iSw8E5MWlnDTAOLm3HD0u+os53JqaOqgtj34=;
    b=pS1oVs6qSAFDsfg1wSNKOwE0FIKlNuA11Ae3DWbIj4Kimt4O/l89WNqVt6fKl7WqAa
    C2lEeWG55kl9Td6r+Z7BE+5/LCu4U5VDYajI1EfO/TFMxlIsETP1jJoFQVW8qjPkAvYm
    TPKyE7Rz4KofjKtrSTRBq5B4q2fzNRZuInABdrZchO0qywq87Anckmez3poT+pftQMe2
    8E6cc5NchkGDMmmGzLOCHGsI4L5i2hU9yXsj6/gxSNv3MWZjjTT1cFN4yKZBV7HnYF6m
    3pHQ9hrt2vce+POWBWjuYfpYRGDWZVakHohVGU2v84YF0YluUpI8LgUugJCvxRjPuhu2
    8ZXw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796567530;
    s=strato-dkim-0002; d=xenosoft.de;
    h=In-Reply-To:Date:Message-ID:From:References:Cc:To:Subject:Cc:Date:
    From:Subject:Sender;
    bh=5vpeEo+iSw8E5MWlnDTAOLm3HD0u+os53JqaOqgtj34=;
    b=mbrxiwX4TfNrMLC64xlyZdMnSiSZSbeUgAKALHC4joofDDpggFdigGGRgk8VNDUBY1
    cEEoMA/h/VCGKYzVeg6HPBlS21nVIj33GKeGI+Gnw3zD5lDQ7kYFGODWhiCoNGCFJV6E
    WbIpCE49XCn5KZLa3zpnkwAbrGeCevHPuNssrBKBw0Cs14i9qsowiS158hlNwIiyEYH2
    fJrnyKoDFTRW7JVuQKK53rSLWhepBuSuQ1pUmnLrwy4lsA1cv+X2OVR/Lc24hEZQ5Yxs
    vOzXsZAfctfPG9DCYE9B2MEjVkZsYvJEwXNFBXhFPGmXgOsRpKjSTTRZH8dV+4t5Ktea
    o3jg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796567530;
    s=strato-dkim-0003; d=xenosoft.de;
    h=In-Reply-To:Date:Message-ID:From:References:Cc:To:Subject:Cc:Date:
    From:Subject:Sender;
    bh=5vpeEo+iSw8E5MWlnDTAOLm3HD0u+os53JqaOqgtj34=;
    b=FQkzhQs1FSTLiDqMoGRQfPROKfrhu6LP+6FT20yWC0O4dC/Y1zXk07KzjossUdt/3g
    qtwy0y2mKIlIbGvYDTCA==
X-RZG-AUTH: ":L2QefEenb+UdBJSdRCXu93KJ1bmSGnhMdmOod1DhGN0rBVhd9dFr4thIFiqT9BURIi+l7Bng"
Received: from void-ppc.a-eon.tld
    by smtp.strato.de (RZmta 55.6.3 DYNA|AUTH)
    with ESMTPSA id e825d92B6EW7KBS
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sun, 6 Dec 2026 15:32:07 +0100 (CET)
Subject: Re: [PREEMPT] Kernel panic - not syncing: stack-protector: Kernel
 stack is corrupted
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Damien Stewart <hypexed@yahoo.com.au>,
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
 <9097026f-4429-4294-955c-abc6ede5277d@kernel.org>
From: Christian Zigotzky <chzigotzky@xenosoft.de>
Organization: A-EON Open Source
Message-ID: <fcd40e50-2734-0661-8e2c-454af41bbe2c@xenosoft.de>
Date: Sun, 6 Dec 2026 15:32:07 +0100
X-Mailer: Warpzilla/35.0.3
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
In-Reply-To: <9097026f-4429-4294-955c-abc6ede5277d@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 06/12/26 11:53, Christophe Leroy (CS GROUP) wrote:
> Hi Damien,
>
> Le 06/12/2026 à 07:25, Damien Stewart a écrit :
>> On 25/11/26 3:28 pm, Christian Zigotzky wrote:
>>>
>>> It is very difficult to figure out what the issue is because it 
>>> occurs sporadically.
>>>
>>> Cheers,
>>> Christian 
>>
>>
>> So after reading info I've found I'm sure it's due to the same issue 
>> that has plagued PPC64 before. I've examined ASM code and found the 
>> compiler is caching register r13 into r10 in the 7.3.0 kernel build 
>> which I found corrupted the canary. So it's reading off a stale PACA 
>> pointer, yes, that old canard again.
>>
>> The cause looks to be no static TLS register on PPC64 so the volatile 
>> PACA is used instead. The problem being the compiler doesn't seem to 
>> be aware the PACA is volatile so any preemptive move switching a task 
>> can change it. In that case I wonder if the current PACA should 
>> contain an extra pointer that is always guaranteed to hold current 
>> task context for that CPU.
>>
>>
>> So GCC version 9.4.0 and GCC version 10.4.0 are known to cause it in 
>> compiled code. The bug is rather annoying as the source code looks 
>> fine but machine code generated by certain compilers producing 
>> unstable code. The GCC option "-mstack-protector-guard-reg=r13" 
>> should solve it. Which option CONFIG_STACKPROTECTOR should enable. 
>> But, only for later compilers. If an earlier compiler must be used, 
>> to circumvent any other build or code issues, then a clean patch to 
>> tell the compiler r13 is volatile looks like one solution.
>>
>
> Can you provide more details, like the disassembly of the function 
> where you suspect the use of r10 being a problem ?
>
> What do you mean by "Which option CONFIG_STACKPROTECTOR should enable" ?
> STACKPROTECTOR cannot be selected if the compiler doesn't support 
> -mstackprotector-guard-reg=r13,  see commit bf6cbd0c87f3 ("powerpc: 
> Fix stackprotector detection for non-glibc toolchains") and commit 
> 06ec27aea9fc ("powerpc/64: add stack protector support")
>
> So with older compilers you just can't select CONFIG_STACKPROTECTOR 
> because powerpc doesn't select CONFIG_HAVE_STACKPROTECTOR in that case.
>
> Christophe
>
Hi all,

Should I compile the RC6 with GCC11?

CONFIG_STACKPROTECTOR was already enabled in RC5. Or should I try 
disabling CONFIG_STACKPROTECTOR_STRONG?

What should I do?

Thanks,
Christian

-- 
Sent with Warpzilla 35.0.3 (https://github.com/chzigotzky/Web-Browsers-and-Suites-for-Linux-PPC/releases/tag/Warpzilla_35.0.3)


