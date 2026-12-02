Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D83606A330
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 16:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWp/7PUF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfjLc6wQlz2yMl;
	Thu, 03 Dec 2026 03:06:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796227608;
	cv=none; b=gt0k9HqX7ShlN8J9PMS8cNX3HZ1vJ6S2rxwwGRisYnXvT4UmjvwZQjbACt+8FWEU1eLYRUFJoiU7WbbHutmLA6rnijteVIAWKJWmRIvsZr+6c040dszXVji6B2EMnal9aD8ro29u8RAMuZwP4VOaN5cBw0nC8MlDcm+hb/w1uu2515jzXqx2u0oCK9lHF7xlGrM8r3m8U1uTGhPWmZ9aNnA6l0bF0N4n7j3rDvLdsKMyZsD+FgJazUsuSfeO3/zkNb4NkO3RIfMO40xAiVO8Gq5Bqy+caWYEr/q1lUts0rtZLf4rSTCzL6F+RbMpbQLezdFb+8ltmi/Cl525h9KIwg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796227608; c=relaxed/relaxed;
	bh=d6UFakdXganQDtJe83SFYjvbBNrcBBcnp5XxIkXwk0Q=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=IkBbtwWEizL6Ri/umPmRZnTMT84w+A/UbdnCO+tMsE80pqoYtvQ61LHZBsquwZIF99Dp3qo3tcMg//CzOOnjXu50evMFXjCXHVnOjPrwKy8mCOUzyZBgBkUN8VqyTNpLZKQoxqlG4xD2amoumDa3XjPbtdjmD6CUBZNXaCpiywuYdwLYWM7KM5H//QHnoRaaVp+giGLOGNup0ORmTAhEjfZhbTenNvNEA5/N0uWZvLIrhuUazg0uJ4Xzy6+wiPvvpew9sp5BOCX9gCsvyjGAGMtVEVeNawTtSOM5KJgeoem9xXDbfrotqH5WDFeE1jDlMTfeOWPOmV2RbJvEQtlZEw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWp/7PUF; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWp/7PUF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfjLb5yd2z2yDc
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 03:06:47 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9FE3B61285;
	Wed,  2 Dec 2026 16:06:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6484F1F00896;
	Wed,  2 Dec 2026 16:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227604;
	bh=d6UFakdXganQDtJe83SFYjvbBNrcBBcnp5XxIkXwk0Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hWp/7PUFtg6BHZ65SUbT4bOKeDRyd/1EcMeHjUJg6VPgjn4Sg/dRY1CuOlgbnWzpm
	 NaXUUtBvtUHoHwDKR3wdPeRNvA7csSf+FQGStIaPpzIv+PYPOIOzOjM9E8AF4dVykS
	 E6ejfL2h5yDVTLdeYIE0L2DndozTpD6pxA7FKjj6F3kE44G2FhUriUUKwrFaeFCEyg
	 rMoDIV/0ZqOrjDeGdrJE8PCWzvd9QmpHSF/Owp0X0IXx1AHt7yU2c+QtSdrqdGwNsT
	 ZByJh8k2bXq+2dDxM8mJNqHgJ6igcfhDA3diHYA+z3XaZEYr8T4v9PWJ2vP3oRKF/N
	 hfYkYin5eVRlA==
Message-ID: <a62ed9dd-743f-46e7-a7f5-05ba1ddc23b5@kernel.org>
Date: Wed, 2 Dec 2026 17:06:30 +0100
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
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
To: Dave Hansen <dave.hansen@intel.com>,
 James Houghton <jthoughton@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>,
 Jens Axboe <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>,
 Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>,
 Simon Schuster <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>,
 Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org,
 linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
References: <20261202023920.595207-1-jthoughton@google.com>
 <ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org>
 <b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 02/12/2026 à 16:24, Dave Hansen a écrit :
> On 12/2/26 07:04, Christophe Leroy (CS GROUP) wrote:
>> Also about the masked user access path, the principle of that path is to
>> be branch-less, the whole purpose was the remove the test/branch from
>> access_ok(). With your new check it is not anymore branch-less
> 
> Branches themselves are OK. The problem branches are around access
> checks because they potentially allow transient execution paths to skip
> the checking.
> 
> In this case, the new check forces a return before any accesses happen
> or any bounds checks are done. If the new check was incorrectly
> speculated, we'd just have transient execution doing what the
> *architectural* path is allowed to do today.
> 
> I _think_ that's OK, at least from a spectre v1 perspective. But it
> could definitely use some more eyeballs on it.

Thanks for the explanation.

> 
> I do agree with you about the code size concerns.
> 

Behind the code size, my worry is that for a simple get_user() with is 
more or less a simple memory read, we end up with 3 memory reads because 
we first need to read paca->__current, then paca->__current->mm

Other point, is current->mm == NULL the only problematic situation ? No 
risk to have ->mm not NULL yet not the right one ? Isn't it this that 
had to be fixed by commit 2520694e6048 ("KVM: Reject user accesses to 
guest memory if current->mm != kvm->mm") ?

Christophe


