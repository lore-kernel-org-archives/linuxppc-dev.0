Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A148D606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 11:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGyeLs90
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfZb20f3wz2xPb;
	Wed, 02 Dec 2026 22:02:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796209325;
	cv=none; b=kmvUm9PzgtOOeNoUUYqyi1xnX4zCUlgMmj7FjxqMOvqxWXwSfb1C6jC69ILq4a/Ya6dNDftM3CH4Td0ppKHilRRRC/Si6/YqmI3ccI8VVr6I/VYsUJShCstgcbfNZZmTl6Jy2y5EY8c0Y5ukrBvta4YWu60sOYfVWnY7EKJrldhi3Kmdj8krBVo053k1SK677jjUjVAdK+Pdp+dRRf2dhPqbh64TjccLhe1c/e1X8nf9eTJLloUhwXCiib7C9s2lM/yEifoTFI+WRzz8XIPkLpMMVhAzUfkMlzbO6+Q57k8AiomY4gNSVjlWTDwPnTrabAgsxs6u1zbbSIq6fbyunQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796209325; c=relaxed/relaxed;
	bh=NXUzVKbAlWEJPiIdbp5Pcm+0GRSouvgcF+GSUMw2XiY=;
	h=Message-ID:Date:MIME-Version:Subject:From:To:Cc:References:
	 In-Reply-To:Content-Type; b=VWz2PX4FUp1Hgu4VLaErgiLNfEccSRmVWiycPr8WZH/1sCWQXaV/5uPlUSLhpGZrMb0U+pzr9R2ibCtu3k5a8/zeAMYejOqb2bCJUR/GO8JQuVTtArxxkEwXJh2AJuPWFCqvEJh9mnVcb4+z+2l1Lw6PnDVVH50seA4rDR3wT1FxD5E1R4UEedSNfrQB+IiZkdBZkGasze4WgEc5l4TG9XCTz/nMBIGT/vEEwYFHJywAyN06LtLJJioBOP4X6vE2uY/zgFLWJJHh0Bra8v5xcZMyQsGxfra50BJoxsHE1StsaVf+Ckl71G51QnptXWS/W7rQJt0+zsXPSNjZ9oZPIQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGyeLs90; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGyeLs90;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfZb06gN5z2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 22:02:04 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D46C46276E;
	Wed,  2 Dec 2026 11:02:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620241F00925;
	Wed,  2 Dec 2026 11:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796209321;
	bh=NXUzVKbAlWEJPiIdbp5Pcm+0GRSouvgcF+GSUMw2XiY=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=AGyeLs90Y8bHCKF1JgBpXe6jQYUnROdqrG4yWjfswQ+th3rc9xVP0/++qMq9MA1ae
	 /+ZpDVTqDrcBI31FqU2eWSLPZu/7gT9Ed6i+/a5i9bBscRkU5KUkPjwLBbBttPBmzT
	 my3xpi5yFtLWHjeiDdQ/tOXyhKI9/LLKqFW4BJGmEv7tlIMUvq67VSVN4lDYTYoVna
	 7TLhsNrMvUToml2DVZSXZhSzrX5EJkETIdJKLC0erARLt6LjM4KN8AKp1Rp5LypKbM
	 BpfXIZB5R7UZvf6B8r/qMFDTBeBQ3hD1yAqj6pklVl2VnI8glsP3To43c8l9dCXe13
	 KgwC4gQB1LW1A==
Message-ID: <4c1987da-92ea-40bd-82c4-22cbd1cd4dcf@kernel.org>
Date: Wed, 2 Dec 2026 12:01:54 +0100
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
Subject: Re: [PATCH 1/3] powerpc: Add support for 128-bit cmpxchg
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
To: David Laight <david.laight.linux@gmail.com>
Cc: "Nysal Jan K.A." <nysal@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
 Jeevitha Palanisamy <jeevitha@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Ryan Roberts <ryan.roberts@arm.com>, Andreas Larsson <andreas@gaisler.com>,
 Usama Arif <usama.arif@linux.dev>, Kevin Brodsky <kevin.brodsky@arm.com>,
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
 <20261125174035.1412724-2-nysal@linux.ibm.com>
 <82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
 <20261202095747.0009eb79@pumpkin>
 <2b03573f-da09-479c-a87d-6ac41737caa8@kernel.org>
Content-Language: fr-FR
In-Reply-To: <2b03573f-da09-479c-a87d-6ac41737caa8@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 02/12/2026 à 11:13, Christophe Leroy (CS GROUP) a écrit :
> 
> 
> Le 02/12/2026 à 10:57, David Laight a écrit :
>> On Mon, 30 Nov 2026 18:58:11 +0100
>> "Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:
>>
>>> Why a memory clobber ? Is it to get a barrier ? Otherwise I see no
>>> direct hidden memory modification in the sequence.
>>
>> I found something horrid during testing:
>> The compiler (gcc) will spill the value of a memory operand to stack.
>> So:
>> long f(long *p)
>> {
>>      register long x asm("r3");
>>
>>      asm( "opcode %[x],%[p]" : [x] "=&r" (x) : [p] "m" (*p));
>>      return x;
>> }
>> compiles to:
>> f:
>>          ld 9,0(3)
>>          std 9,-16(1)
>>          ori 2,2,0
>>          opcode 3,-16(1)
>>          blr
> 
> What 'opcode' is that ? Because powerpc is a RISC processor, there is no 
> way ALU operation can operate on something else than registers.
> 
> With xor as opcode I get:
> 
>    11                      .previous
>    12                      .type    f, @function
>    13                  .L.f:
>    14                  .LFB0:
>    15 ???? 00000010         .cfi_startproc
>    15      00000000
>    15      017A5200
>    15      04784101
>    15      1B0C0100
>    16 ???? E9230000         ld 9,0(3)
>    17 ???? F921FFF0         std 9,-16(1)
>    18 ???? 60420000         ori 2,2,0
>    19                  #APP
>    20                   # 5 "toto.c" 1
>    21 ???? 7E030278         xor 3,-16(1)
> ****  Error: operand out of range (-16 is not between 0 and 31)
> ****  Error: syntax error; found `(', expected `,'
>    22                   # 0 "" 2
>    23                  #NO_APP
>    24 ???? 4E800020         blr
> 
> 
>> That really isn't what was intended.
>> (I suspect it can also to the same for an output.)
>> The only way I can see to avoid that is to explicitly pass the address
>> in a register and use a memory clobber.
>>
>> I wonder how much asm assumes a "m" operand references the
>> 'obvious' memory area.
>>
>> I'm not sure what the 'ori 2,2,0' is for.
>> I also tried casting the pointer to a struct with a 'char x[]'
>> member - that generated an ICE when it tried to copy it.
>> Using volatile makes no difference.
>>

Wondering what you intent to do exactly. Isn't is something like:

long f(long *p)
{
     register long x asm("r3");

     asm( "xor %[x],%[p],%[p]" : [x] "=&r" (x) : [p] "r" (*p));
     return x;
}

Which gives

0000000000005460 <f>:
     5460:       00 00 23 e9     ld      r9,0(r3)
     5464:       78 4a 23 7d     xor     r3,r9,r9
     5468:       20 00 80 4e     blr

Christophe

