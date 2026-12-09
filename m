Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67419606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 06:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buserror.net header.i=@buserror.net header.a=rsa-sha256 header.s=rsa_sel header.b=d0vOhNp+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkmlB10qRz2y7W;
	Wed, 09 Dec 2026 17:53:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=165.227.176.147
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796799222;
	cv=none; b=jz4pwdddfIFSchWEp87D3uGbKV+CvzgVrqiOUl2Di0qdLIbMIpB4a3J1NwodaatNKsdzCT6jvqjnWM33phjghj5EA9UrdVTJt93JTd+65UmP931w20VQeflbcoQ7dvXPjK3C3qwpUo+4bkBOwzd9lHK3Wo+hl1ZHlBfCofMVETFujyw/KWfY2c0GQJvNWoNKk9ZLA93/pA4lHrnXNh+I0/YFxKZBqOyMFVTkj2OxDVKifUo59sJ9qxBV9KacxNETA47QxcysMOdAx2lCieXDY0iQDAic03Chv9LmE6IF0VhdeFSYSF+fVHw76k9n7/jzw0gy+7CDhoAZ73DbxfZUnA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796799222; c=relaxed/relaxed;
	bh=tiRQdB/hbVReKRaycMFP11inKltK9dGKf+AmJf8PVBw=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=G+sUBiVTpJpsaeAXN0QFjL/st2Sj/XnH+QSUYOtpJl1/D7Tb4CxlQqF8iDZceX/PYESA7d7vlKZtekPWq4vO+UyUgA5IO9qZpp05LvXQhXO33Kgb/lcSQRA3gD8vHSHvmGdjDqKwElj40cAjScL6L/QuAFFd/8t3iXdo2qrmSjHtmePZY3H5hLi64P6GxY3xYsTfjvCuw/SdSOEL2y7PZN8NkXyXl/bjA/oCQ9UW7+e+59owM9xrXHCWLkf5PgRpChzbRMKhR2jseZSGJ1LhzVjvjvTegenY/RJkfnSeLejWQ6/bUW51jZPL0oluX/+6b7V8eT+PpOfyFNabqpmd6g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=buserror.net; dkim=pass (2048-bit key; unprotected) header.d=buserror.net header.i=@buserror.net header.a=rsa-sha256 header.s=rsa_sel header.b=d0vOhNp+; dkim-atps=neutral; spf=pass (client-ip=165.227.176.147; helo=baldur.buserror.net; envelope-from=oss@buserror.net; receiver=lists.ozlabs.org) smtp.mailfrom=buserror.net
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=buserror.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=buserror.net header.i=@buserror.net header.a=rsa-sha256 header.s=rsa_sel header.b=d0vOhNp+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=buserror.net (client-ip=165.227.176.147; helo=baldur.buserror.net; envelope-from=oss@buserror.net; receiver=lists.ozlabs.org)
X-Greylist: delayed 2504 seconds by postgrey-1.37 at boromir; Wed, 09 Dec 2026 17:53:41 AEDT
Received: from baldur.buserror.net (baldur.buserror.net [165.227.176.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkml91FTFz2xqv
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 17:53:41 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=buserror.net; s=rsa_sel; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Reply-To:Content-ID:Content-Description;
	bh=tiRQdB/hbVReKRaycMFP11inKltK9dGKf+AmJf8PVBw=; b=d0vOhNp+cvSdJLOFd85o6WJAyY
	0tb8ZUaYLXOIR0AbsPbkOMCQNpmg/DAo6DhLgWRvnxdqk46gXEI8DaP/l+QhAAltkNWApUKqKbt8p
	nCIXIFdJ1gtonB/Yrgx5RovCoghzJ6H7kARNDj31OrWVBE7Tb1JaipduXneTgbYOboa8OcRtRS97x
	bkbo0Vako+Pvpq+CNMZsup/713/wxGuwlBojQYCb0fm5M1oMuEypr6vjecuVAhJHa2bM/ozPl7Qzv
	9YDwIaG70h0x86l8+TrIUV7Wk3uvVLXfTmpBd3shEG2sSLQ2woe2RKY8v/6JFRK65xUCnSuooICF6
	SdtT0a6g==;
Received: from 71-34-16-191.mpls.qwest.net ([71.34.16.191] helo=[192.168.0.8])
	by baldur.buserror.net with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.98.2)
	(envelope-from <oss@buserror.net>)
	id 1xbAit-00000002azs-0ySY;
	Wed, 09 Dec 2026 00:00:15 -0600
Message-ID: <20ee81ba-d265-4ef3-8ad7-0d6b5c861276@buserror.net>
Date: Wed, 9 Dec 2026 00:00:11 -0600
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
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v3 04/10] powerpc: kvm: allow flexible PAGE_OFFSET
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Arnd Bergmann <arnd@kernel.org>,
 linux-mm@kvack.org
Cc: Andreas Larsson <andreas@gaisler.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>,
 Jason Gunthorpe <jgg@nvidia.com>, Linus Walleij <linusw@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Lucas Stach <l.stach@pengutronix.de>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Malin Jonsson <malin.jonsson@est.tech>, Matthew Wilcox
 <willy@infradead.org>, Michael Ellerman <mpe@ellerman.id.au>,
 Michal Simek <monstr@monstr.eu>, Mike Rapoport <rppt@kernel.org>,
 Nicholas Piggin <npiggin@gmail.com>, Nishanth Menon <nm@ti.com>,
 Richard Weinberger <richard@nod.at>, Russell King <linux@armlinux.org.uk>,
 Thomas Gleixner <tglx@linutronix.de>, linux-arm-kernel@lists.infradead.org,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, x86@kernel.org
References: <20261116124832.662455-1-arnd@kernel.org>
 <20261116124832.662455-5-arnd@kernel.org>
 <afebfaf5-f3ee-4234-875d-e5ebf1ee64fd@kernel.org>
 <83495d02-4e09-40f0-94fe-e57a1e73d1a3@app.fastmail.com>
 <14e28b99-12dc-4000-a704-8b46cfeb3c0f@kernel.org>
Content-Language: en-US
From: Crystal Wood <oss@buserror.net>
In-Reply-To: <14e28b99-12dc-4000-a704-8b46cfeb3c0f@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 71.34.16.191
X-SA-Exim-Rcpt-To: chleroy@kernel.org, arnd@arndb.de, arnd@kernel.org, linux-mm@kvack.org, andreas@gaisler.com, akpm@linux-foundation.org, dave.hansen@linux.intel.com, david@kernel.org, hpa@zytor.com, mingo@redhat.com, jgg@nvidia.com, linusw@kernel.org, ljs@kernel.org, l.stach@pengutronix.de, maddy@linux.ibm.com, malin.jonsson@est.tech, willy@infradead.org, mpe@ellerman.id.au, monstr@monstr.eu, rppt@kernel.org, npiggin@gmail.com, nm@ti.com, richard@nod.at, linux@armlinux.org.uk, tglx@linutronix.de, linux-arm-kernel@lists.infradead.org, linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, x86@kernel.org
X-SA-Exim-Mail-From: oss@buserror.net
X-SA-Exim-Scanned: No (on baldur.buserror.net); SAEximRunCond expanded to false
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/17/26 9:11 AM, Christophe Leroy (CS GROUP) wrote:
> 
> 
> Le 16/11/2026 à 23:54, Arnd Bergmann a écrit :
>> On Mon, Nov 16, 2026, at 14:38, Christophe Leroy (CS GROUP) wrote:
>>> Le 16/11/2026 à 13:48, Arnd Bergmann a écrit :
>>>> @@ -115,7 +115,8 @@ static u32 get_host_mas0(unsigned long eaddr)
>>>>        mtspr(SPRN_MAS6, 0);
>>>>        mas4 = mfspr(SPRN_MAS4);
>>>>        mtspr(SPRN_MAS4, mas4 & ~MAS4_TLBSEL_MASK);
>>>> -    asm volatile("tlbsx 0, %0" : : "b" (eaddr & ~CONFIG_PAGE_OFFSET));
>>>> +    asm volatile("tlbsx 0, %0" :
>>>> +        : "b" (eaddr & (rounddown_pow_of_two(PAGE_OFFSET)-1)));
>>>
>>> I think this is not valid.
>>>
>>> With PAGE_OFFSET equal to 0xc0000000,
>>>
>>> Before:
>>>
>>> eaddr & 0x3fffffff
>>>
>>> Now:
>>>
>>> eaddr & (0x80000000 - 1) = eaddr & 0x7fffffff
>>
>> I'm probably still misunderstanding the intention of this code then,
>> my reading of the comment was that both 0x3fffffff and 0x7fffffff
>> would be valid choices here as both are below PAGE_OFFSET and
>> large enough to alias the correct set.
>>
>> What are the actual requirements for the mask?

I think the patch is fine (though I haven't tested it).  We just want a
user address with the right set.

> I'm also struggling to understand this so I might be wrong. My 
> understanding at the moment is that here we are looking for the physical 
> address matching that effective addr in order to find the 1:1 MMU 
> mapping. The particularity of booke is that you cannot turn off the MMU, 
> so to simulate MMU off you have to have a MMU translation to translate 
> logical address 0 to physical address 0.
> 
> Therefore IIUC the correct calculation should be (eaddr - PAGE_OFFSET)

Besides the issue that Arnd pointed out, eaddr isn't a kernel address.
It could be any guest address.

> I guess we need some feedback from Scott Cristal Wood, but I have not 
> seen this person recently on the lists.

I'm just "Crystal Wood" now.

-Crystal

