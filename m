Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 581A8606A32C
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 16:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AakGL98x
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfjRL0PH9z2xmV;
	Thu, 03 Dec 2026 03:10:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796227853;
	cv=none; b=RoC/iAvcuNO4MTGgi+7VVy79hAOmi5V8hAtiXHDjvuAydS4usCx22bxM6C7k9RlmUTEi2NVyzg7lv3kDwHpd+vXFfKLK5wLrZTsWHbXhW9VHQBTKf0H7Sw7D3+jzsgLE83WZLOrHl3eqSBbDSlwF2K549wMuic7226J7Aq/5PWqfDlo5BP1MQDk7DGUFkgf7dOPsN11laA1Djl/3/FfnL9Fgw8Vey1v7rmRD/BQ4mHBztw35yOwvX8KbwmiojPZ+QPrjEyPrExY2Z3PDEtl6S8sk5SLPpAu138Tbbc0RU98Co3zbxn6ZeVm8rXXp6qsfMwsOjFrvbjvLWrVkq4qyJA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796227853; c=relaxed/relaxed;
	bh=oiaL6pDTrrdUeXMPpKwh0B6lc3q5B4pebz/X3ZBBRKs=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=hf4jgp4mes8b7Vc8s9omP7InB2ye0d1FNoZb5+pl4K7rUSpd9A2+uY8vJvZzxqdBXC0k090wr06oXbEBxu5BPFLTVYZ8zaOuH443d0fsEdnL4a46FUe7SEl8V6p1kvMU8ukxI8TNSGtzunkLECdwyy5hVeT9OoLKyN4Yt/ruJEgO51OMY9e6kSms/9CNo3Suz/C5cxh1v8uxuqTrYJi81LrjqBXu28ek/MXXyHQc6rpIhY5T52VztT5C7dIvwpej0A5AOKtbRCbqZukd+QaqHbjLCCIj3Fi9xxiQaE/Cqz8EDov+8Dz/N5PN4VQU1n9LkmZHfWMZc7IoUGFseXiyDQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AakGL98x; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AakGL98x;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfjRK20fKz2xlk
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 03:10:53 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B758A4137F;
	Wed,  2 Dec 2026 16:10:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049141F00893;
	Wed,  2 Dec 2026 16:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227850;
	bh=oiaL6pDTrrdUeXMPpKwh0B6lc3q5B4pebz/X3ZBBRKs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=AakGL98xGF+w8QmFS+Vzqx3f1MWVJL7/57i5OwfJf3AOEUtKo3uB4YRNHaDJzcr2J
	 aOGIpEvGWh86ARzXOuyPgqqKS11Mf6KMZekxzTxaGn/fOdq0Q+Ih/rTrnG47Am4wBX
	 0eneGi739ZCMEW8U8Cb+z5Bvlr0Mq11UO42YO1OGOw4WlEQf2J1wzHohwuIoPQIWBM
	 ZXFsKCcsCcnKszguiL+TXSHsVsUwKKGI8X6NVlCy86hkx+fbfOIbuDhsQxk9bosUEY
	 bZpqMH+qaNAW/N8BrJloLyNf/9ORZlsi0usjazJFLukdFUIENgofy0Y7vfha68ryWg
	 imS2TwC4/Yaiw==
Message-ID: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
Date: Wed, 2 Dec 2026 17:10:38 +0100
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
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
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
 <20261202023920.595207-13-jthoughton@google.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261202023920.595207-13-jthoughton@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 02/12/2026 à 03:39, James Houghton a écrit :
> __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> access_ok(): they rely on the caller having called it earlier. That
> earlier check may have happened in a different context, e.g. KVM checks
> a guest's memory slots when they are set up, and then accesses them
> through __copy_{from,to}_user() from whichever task happens to run the
> vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> these accesses.
> 
> Add uaccess_should_fail(), which combines the NULL current->mm check
> with the existing should_fail_usercopy() fault injection, and use it in
> place of should_fail_usercopy() in __copy_{from,to}_user() and
> __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> should_fail_usercopy(), so only add the NULL mm check there, rather than
> start injecting failures that some of its callers don't expect, e.g.
> __wp_page_copy_user() warns if the copy fails twice.
> 

Instead, shouldn't we try to get rid of this unchecked user accesses 
completely ? Linus started already to try and get rid of __get_user() 
and __put_user() completely. Shouldn't we continue in that direction ?

Christophe

