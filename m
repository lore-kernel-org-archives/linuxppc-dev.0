Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B01E606A322
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 21:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SV9RBQGL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfrQ02x4vz3cZk;
	Thu, 03 Dec 2026 08:25:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796246712;
	cv=none; b=Ku9hLhH6lmxDP/28Slyeu4gcxH6x8bwTdoZM1l1E6WXpF4oKVwnmIzm1NZRQHIlFuzJy+2aSdljgP4m7Ad69zW4b664QpBgnJ5is/wNJQIpID0yfNe9hwkgP9QiL60mCrA6DCfPYijhFGg9kxXuV1TJst2gbna6ueVC+ADgIIOHmwx2uFO/gBgaBNIYtD6p6ZurPfUTHNqsaSRmTq2TTmmkjhqbjE9PzQKXY+Hx2+ApqArwJozVY9+k8xXn7VfCBCYS5KLiR86tdPVmThtgKKYhtHz4xSWCmR+EzaTdoqZeu47kNHZ4lU+oZ/YpMzKsCR/iNkGun1G9XBZpUKDscAg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796246712; c=relaxed/relaxed;
	bh=alO9JJyw6dx3mssD+j71jMxTtDAJ/clmTDc0CJxeC/c=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=AkIilJvI4KjYH84//zY8CrwCokfv8jgNkIS7TxHGJorInPhbMWc0jIjHBAJ7PhODqEAEWIgaheZGaI1/OWaj0QLY7XFCuAvYTr+n4RA7W0yRhE2KMha3MFhwulMOqeoJoUodSqiIOACptj/9NxzALYF8Uhe0cAZZuS7BDAvcpFFysCaDwVMXrYJUyDJqEEIE27haqqVEB+l21wBUFYdW67Vi7np2RCED4WRsJ1YqlYZHdQy3Lg8FCcXvIH0QAK7Bh0QGD+JZHq8uLs0DaH3ZywdUhFbh4Asoc5FXyAD0Th/r5dNWEo2M3V8UXlY9N59fzaUWwGBMG8A0Xsptd+Ayvg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SV9RBQGL; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jpoimboe@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SV9RBQGL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jpoimboe@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfrPz3pLyz3cZT
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 08:25:11 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 16A5E40A3A;
	Wed,  2 Dec 2026 21:25:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4AC01F000C1;
	Wed,  2 Dec 2026 21:25:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796246708;
	bh=alO9JJyw6dx3mssD+j71jMxTtDAJ/clmTDc0CJxeC/c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SV9RBQGLXcaHaLlgMlMe1eA2jWBjSSnARTsAUThJit4Hxbh8ev1U/f/9UMlXySiTi
	 wVNr5TNCv6Hi2zydxqquHRdtgn4p/n0ZF1gSPhq+qkIC+I1NfCekfDQ2sao90/PIaY
	 psinN+wNebCP6AW5MwEdlz0/nNTGMsUrSRXp/o36yoZRX4kTr+12tpoSRvzWXqZJpw
	 VvsvVg5bKl+ggTHU8nRRCNJQc59aBs1FcP7WFw4CAgMwIOV5IWG1awj6S0LZLhgjxF
	 aQO59idQYg7dlyZ/Y92IGtL2OwTowo8OcyJg4+OG0f/N0sN3sgzf8raPBIVvwVr9Tc
	 XvJ+uBJS2kc0Q==
Date: Wed, 2 Dec 2026 13:25:06 -0800
From: Josh Poimboeuf <jpoimboe@kernel.org>
To: Shivang Upadhyay <shivangu@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, 
	ritesh.list@gmail.com, sshegde@linux.ibm.com, peterz@infradead.org, ardb@kernel.org, 
	will@kernel.org, sv@linux.ibm.com, joe.lawrence@redhat.com, song@kernel.org, 
	mingo@kernel.org, mbenes@suse.cz
Subject: Re: [PATCH v3 00/11] objtool/powerpc: Fix up feature section
 alternatives at build time
Message-ID: <axCJHIhmBcbdlVFH@jpoimboe>
References: <20261202074059.899491-1-shivangu@linux.ibm.com>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261202074059.899491-1-shivangu@linux.ibm.com>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 01:10:47PM +0530, Shivang Upadhyay wrote:
> The replacement code of a powerpc feature section (BEGIN_FTR_SECTION /
> FTR_SECTION_ELSE / ALT_FTR_SECTION_END macros) is emitted into a __ftr_alt_*
> section.  At boot, apply_feature_fixups() copies the replacement code over it.
> Since the copy lands at a different address than the one it was linked for, the
> PC-relative branches in it have to be translated, which is currently done at
> runtime by patch_feature_section().
> 
> This has two drawbacks:
> 
>  - __ftr_alt_* sections are allocatable but not executable, so the
>    linker cannot insert branch stubs for them.  They therefore have to
>    be placed close to .text, and every branch in them must reach its
>    target directly.  This can break the build as the kernel grows.

Is this a real issue or is it theoretical?

>  - The branches are translated on every boot, although everything
>    needed to do it is known at link time.

x86 also does something similar for its alternatives, I'm not sure
that's much of a drawback though.

Presumably objtool-on-vmlinux adds some slowness to the build.

> This series moves the translation to build time.  After vmlinux is
> linked, objtool is run on it with the new --alt-fixup option.  It parses
> the __ftr_fixup, __mmu_ftr_fixup and __fw_ftr_fixup tables, and for each
> PC-relative relocation in the replacement code, asks the arch to rewrite
> the instruction so that it is valid at the place it will be copied to.
> With that, the __ftr_alt_* sections are marked executable and moved out
> of .text into their own output section, so the linker can insert stubs
> where needed.
> 
> Objtool does not process modules or the VDSO, so the runtime translation
> is kept for those and only skipped for the core kernel.

So now there are two translation methods of instead of one?

Is there any reason why objtool coudn't be run on linked vDSO and
modules as well?

> Previously, Nicholas Piggin proposed a build-time solution using a custom
> powerpc tool [1].  The approach here builds on that idea, but uses
> objtool's existing ELF parsing and instruction patching infrastructure
> instead of a separate tool.

I notice that last approach was almost 10 years ago, just wondering if
this is a real problem that people are hitting.

-- 
Josh

