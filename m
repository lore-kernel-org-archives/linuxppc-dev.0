Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D726606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 10:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJ4r6yM0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfYW45XkVz2xQK;
	Wed, 02 Dec 2026 21:13:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796206416;
	cv=none; b=UsYt8TWZIpjgP4XvJwa/Iuq2x86GIo7z3gs6gd8/llxttb626+uwLhEVUhHit7fd7afglR5lp2F5D/mqj1l5GXIUSxH9Fpvh92e/aRBPez4eE9A61Nj5dHNC9rtj37DHZc74kGhCkWsLH2zeEbzIfzfvZt1A9/TDjGVVGTf167nm6U0YfDvZW6qvlERpWWtokq9GGmaRmm5uF6h49K1A0i0j3g4Uc+dcnulhCU0UfG4f9V4hIhVCjgYpWgwSRAisq8luSUObQlsuTtU/LS9kRkVZHZTg7maENB3J13+zKj6exS8eQV496NZEaMDoy4dpSunaWWk3aJkNtmFGcOX+vg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796206416; c=relaxed/relaxed;
	bh=m4zARjV4/V9PIAQS1o2ZbWGM986/Y+KkFtJPsWJGhdY=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=Lcd9x/XPPbsGmdbEtSvSPcSDS0Mjp69DW/SPczQrZUUSoKWw35od1ZJH2YPLS+HvPLU6ZSY8pbWUHUj/OaBXTvgEyBwmhQ5C7bqFxh9t422ZgkA8BfirRKuoZqg2iYm0bH3k+E/q0IvGt/iC/qZ5wI1JvZ0a4zP94Z1xp3VKp3tkDVBMyDqEg8wVsrMp1t0fsIMNmUWYcUD061zQGB0zGOqgRuJ4M4tOTQbF6WPH4lH0KB1LqdT94smr+O85dPybLJNh6mQcZlsQOOk8ma6uII7Y7w8EVhh+yJsoVdyrTacwqEBw10ttSzqkXRlTe96ML4Zp+4c0qS5WyeBelY2GBw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJ4r6yM0; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJ4r6yM0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfYW4035yz2xPb
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 21:13:35 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C84F543D42;
	Wed,  2 Dec 2026 10:13:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38B681F000C1;
	Wed,  2 Dec 2026 10:13:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206413;
	bh=m4zARjV4/V9PIAQS1o2ZbWGM986/Y+KkFtJPsWJGhdY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=EJ4r6yM0h6u+JLFbzCPJ3katf6heuOgZmzpX2/iXRjSwsq0+fgBn8uDJZ/RyB8WxV
	 AAv8FzhoUiQgeAsxAnoOPZL2ZOxe++VZ5MrDRsQ8eb4o619pJ+Sf7zZNoaa+OHuj5x
	 rt9ogM4bk+3sJDVWELD7wkZKy9pAg88zlKx3ucRSjhZWAAqAP13QWezGHXNaVSKAH0
	 lU6RRNShbND6a1LMte/luODBS5WKrWS3OYbWbsJuLL3zfxN7oPP/kDLBp/DJhZ4cOX
	 D/svjuzO21UWxI1M9UKEhA8i3RRVpu1Fk99FQuJooMGpNZlZJGt1ND48WF0WW1LqYU
	 FragwhxP3Cx/g==
Message-ID: <2b03573f-da09-479c-a87d-6ac41737caa8@kernel.org>
Date: Wed, 2 Dec 2026 11:13:24 +0100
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
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261202095747.0009eb79@pumpkin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 02/12/2026 à 10:57, David Laight a écrit :
> On Mon, 30 Nov 2026 18:58:11 +0100
> "Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:
> 
>> Why a memory clobber ? Is it to get a barrier ? Otherwise I see no
>> direct hidden memory modification in the sequence.
> 
> I found something horrid during testing:
> The compiler (gcc) will spill the value of a memory operand to stack.
> So:
> long f(long *p)
> {
>      register long x asm("r3");
> 
>      asm( "opcode %[x],%[p]" : [x] "=&r" (x) : [p] "m" (*p));
>      return x;
> }
> compiles to:
> f:
>          ld 9,0(3)
>          std 9,-16(1)
>          ori 2,2,0
>          opcode 3,-16(1)
>          blr

What 'opcode' is that ? Because powerpc is a RISC processor, there is no 
way ALU operation can operate on something else than registers.

With xor as opcode I get:

   11              		.previous
   12              		.type	f, @function
   13              	.L.f:
   14              	.LFB0:
   15 ???? 00000010 		.cfi_startproc
   15      00000000
   15      017A5200
   15      04784101
   15      1B0C0100
   16 ???? E9230000 		ld 9,0(3)
   17 ???? F921FFF0 		std 9,-16(1)
   18 ???? 60420000 		ori 2,2,0
   19              	#APP
   20              	 # 5 "toto.c" 1
   21 ???? 7E030278 		xor 3,-16(1)
****  Error: operand out of range (-16 is not between 0 and 31)
****  Error: syntax error; found `(', expected `,'
   22              	 # 0 "" 2
   23              	#NO_APP
   24 ???? 4E800020 		blr


> That really isn't what was intended.
> (I suspect it can also to the same for an output.)
> The only way I can see to avoid that is to explicitly pass the address
> in a register and use a memory clobber.
> 
> I wonder how much asm assumes a "m" operand references the
> 'obvious' memory area.
> 
> I'm not sure what the 'ori 2,2,0' is for.
> I also tried casting the pointer to a struct with a 'char x[]'
> member - that generated an ICE when it tried to copy it.
> Using volatile makes no difference.
> 
> David
> 
> 

Christophe

