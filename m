Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04910606A6A0
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 15:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONb3FUWH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfgzX63Kmz2yRM;
	Thu, 03 Dec 2026 02:05:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796223912;
	cv=none; b=DN2CGdtL3rGqyajI5snr2ziPJWfOgqLP9b6xq/sZBe1oksMQ/EaVpe/hOUuUJ/9SlPD2YPs1WKUo7sLAxM7j1TZetTT4N7qkQwCP6UwyrwTNarOHwMACNjRpN9Vfzqk44PG9l9MCpbtd2pdJT3YBGo+pQOT6W02ZZxjt2IeBVb5+QtAfPesYQhjiMLjae87P7IxfjEvujF6l/MkgatfgjoRbQIaJ0sq69f5B16jkgcrSfVkIdHA+0wodircJPPq16+R+O95rgyEueDCmseBnNVIhjk1Z+Bu3b1dqiZuIly6w6sFzlT04S7kULprMqxt93RKCeMrcafKY1AJ78djhoA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796223912; c=relaxed/relaxed;
	bh=MwioD7d0fAzPxxW2/QIGQhUJm38wJXEosronTT0s9iM=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=PJEwGhqYRT/GZaR2q85P8GXen75jkHUZK4fDIvuDvfK2b3voQUwJrWFnalQhrR4WRo6px/B2yhKInY5aOWB821Ob3vZKLsJ2UFrDaG/dXRk1Y7JuivjYeEkffCYRe3mPHrVnH0e1dmJhl5HHP8OnEmjJsDRq+4cRj6OvmJLOEXphORwi0BdVhcMonWN7VTm+xeonjjXvUCaWknnrz0HIRmU3oxfJGMTP0xQBBEvVUO0nT0hwgWV6z8YU1r6ig5EARF4Bhr+mlPmVH2ZG7rGao3fKIiK9lrO8xro6TWB1Mvq0eulIDdmNi1MbrjG+YaySCMllzdWwmvnDufhaa/il5A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONb3FUWH; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONb3FUWH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfgzW6lp2z2yR1
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 02:05:11 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 40B9E40DDC;
	Wed,  2 Dec 2026 15:05:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3500E1F00893;
	Wed,  2 Dec 2026 15:04:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223908;
	bh=MwioD7d0fAzPxxW2/QIGQhUJm38wJXEosronTT0s9iM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ONb3FUWH1jNxbULVFXZZD0cPgZkB3i5SuLU4tuJbXOyZcyGtTCoZxH7B3oMko7XN3
	 qVbnU0GaRJCRZh9JPXaB9meD1FskBdu83q5U1pqdw6wCqOMVEo9lrBOW9ieXNXO5Me
	 L50d2useofWwNM86rgRBj7jRlLkJMgLDZZI98gTCCXMPsHIfyP8iB/einvP189GH2o
	 jtPthSWxZ3ehqd+kgh2un8Yg8syyakoEQedxofMv5nXULF0scZ1ZtcCne3yHstdEU+
	 f4Ijph3l981X+zKFqK8tHVX7s2n72xWHAtI9mdnEsES5a0BjQCxvNi7cRqDHQqcK6B
	 C9CH8qfeFPP+g==
Message-ID: <ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org>
Date: Wed, 2 Dec 2026 16:04:50 +0100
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
To: James Houghton <jthoughton@google.com>,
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
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

Le 02/12/2026 à 03:39, James Houghton a écrit :
> Hi everyone,
> 
> This series comes out of a set of bugs that were found in KVM where the
> kernel can sometimes write to a random process's user memory[1]. Sean's
> KVM fixes for those have since been merged, e.g. commit 2520694e6048
> ("KVM: Reject user accesses to guest memory if current->mm != kvm->mm").
> They are still required with this series, as they also handle the case
> where the VM is destroyed from another process, which this series can't
> detect.
> 
> We hit one of the KVM bugs in production, and it was challenging to
> debug. This series makes such bugs, where the kernel is doing uaccess
> without an mm, much more obvious.
> 
> The beginning of this series includes fixes for similar bugs found
> through static analysis with Claude Opus 5.5.
> 
> The main change in v2 is where the new check lives. Following Arnd's
> suggestion[2], it is now in access_ok() itself, plus the masked user
> access paths and the unchecked __copy_{from,to}_user{,_inatomic}()
> accessors, instead of in each generic copy helper. This covers more
> (e.g. get_user(), put_user() and clear_user() on most architectures),
> and makes most new user access code get the check automatically. See
> "Changes in v2" below for the full list.

I'm a bit concerned with this change. It impacts hot pathes. All has 
been done to get access_ok() as light as possible over the years, and 
nowadays we are on the way of removing __get_user() with the argument 
that access_ok() is so light that there is almost no difference between 
get_user() and __get_user(). It looks like your series goes in the 
opposite direction.

Also about the masked user access path, the principle of that path is to 
be branch-less, the whole purpose was the remove the test/branch from 
access_ok(). With your new check it is not anymore branch-less

For a very simple function like:

long mytest(long *ptr);
long mytest(long *ptr)
{
	long val;

	if (get_user(val, ptr))
		return 0;

	return val;
}

Without your patch it is:

00000000000030b0 <mytest>:
     30b0:	39 20 ff ff 	li      r9,-1
     30b4:	79 29 04 80 	clrldi  r9,r9,18
     30b8:	7c 23 48 40 	cmpld   r3,r9
     30bc:	41 c1 00 14 	bgt-    30d0 <mytest+0x20>
     30c0:	e8 63 00 00 	ld      r3,0(r3)
     30c4:	4e 80 00 20 	blr

     30d0:	38 60 00 00 	li      r3,0
     30d4:	4e 80 00 20 	blr

With your patch it adds two memory reads to read paca->__current->mm:

00000000000030e0 <mytest>:
     30e0:	e9 2d 06 58 	ld      r9,1624(r13)
     30e4:	e9 29 04 b0 	ld      r9,1200(r9)
     30e8:	2c 29 00 00 	cmpdi   r9,0
     30ec:	41 c2 00 24 	beq-    3110 <mytest+0x30>

     30f0:	39 20 ff ff 	li      r9,-1
     30f4:	79 29 04 80 	clrldi  r9,r9,18
     30f8:	7c 23 48 40 	cmpld   r3,r9
     30fc:	41 c1 00 18 	bgt-    3114 <mytest+0x34>
     3100:	e8 63 00 00 	ld      r3,0(r3)
     3104:	4e 80 00 20 	blr

     3110:	0f e0 00 00 	twui    r0,0

     3114:	38 60 00 00 	li      r3,0
     3118:	4e 80 00 20 	blr



