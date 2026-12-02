Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4720A606A32C
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 19:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0axCT6h
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfnCC5c6Fz3cH9;
	Thu, 03 Dec 2026 06:00:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796238039;
	cv=none; b=f0TgS7A/JuoMmoqqIf2sFXynfpTxVgvRSh9cRnXdIhewarTREFrTQ4hHY19x+E1iiyZPcum9Iq1w6SM5jMHztkSjXOYOX0FaTbmh16/zHssv6hEarq/Pzbgz9Ans2yQ6BaT9QC/fqQUL2+e5841jE0bFQegbxmHHo7djvObH66imMscDkPkVvGE5vwTJfF6M6Gkj7ZkCC1P59I+xIDp4YIlCjM7XtCPBGGR4XyTJTVDhVNlsZ6oL8rs/DfL58hzSrtepDiCt4jt+rzn8zXOXbjhC7yJTkJzy7HSAtzNxoS23g3E05c5c5teLzVeJMTdLAfi550kyK1ko5cjqlth8Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796238039; c=relaxed/relaxed;
	bh=UoQdeQvFK/CQKA1FerFY8qfpk6Dol2UHcLr9pp66/0U=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=HZ4YaYmnFxSvEfOxooRjYVLIbR7C5trYufOKYSUu/AJtopvhW1n8bQ6GlmUqSuOligaMAhYjB1l+WsoLJyBp/YKc//1fB/5OdRNYuIy1q/Kdcgr2EcbEkMlVY8Q9d9Dzb7A/MTqCidAuouv9ebTwy+cLjYB5hJwPb+wYrt66HVwcngAu20HPpZFeV6Zjuy3zvOg6J0ZbTgFniGZ7/Z6jiROdkJe33Fzv6rVo2Ml7yB0DQoWQi1A/f7/qIehH+HrvOIZ7o1ZCKJVcoyNwZu2XCq0GQ0tS5JJJUzieWtI1Sg1ZjXmYy4HrGEst3aFMO1KKHDUr/wSZfdM/vF5NaUS4rQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0axCT6h; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0axCT6h;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com [IPv6:2a00:1450:4864:20::32e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfnCB0Xvzz3cH3
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 06:00:37 +1100 (AEDT)
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso128289905e9.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 11:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238029; x=1796842829; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UoQdeQvFK/CQKA1FerFY8qfpk6Dol2UHcLr9pp66/0U=;
        b=I0axCT6huqcI+9KTYl9SVNqcwMYMkpzR/q7dUAdgEkDtg8WDhz/yrySD6OKkb6WMnD
         TBl5+UdEogC70yjLeP+T2s7uhV8sSgHfSo7ZbsQNtClXhjhS6x4ze6igqGnGbyaY9K71
         TtvlShxOn1TjpPM1EnPfgj0HTnIrQtvqaQLx0gMktPFREWD9bDnjeMuGFfnIPiWWnqFE
         xP4r11pIRyvtSRvxcrYaM/QhscixsVuDMGouzMxOgacWZcz5Psj3GbLObEcPl+5ksEBQ
         26OXSlyi1xZGWUh5+QNBz6n68y1lVsElDLvCtT6RfyZ8LoptXEL2h5w0i0VO8TNXBebQ
         Q3YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238029; x=1796842829;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UoQdeQvFK/CQKA1FerFY8qfpk6Dol2UHcLr9pp66/0U=;
        b=aCAseYG5hMArpQQmQr8EMi7QxPz+tSibQZLNm374V+w1HKuURxhe3veaR8fv+XeYAh
         JGnviZiqcoX3VM1BaKnwZKWRt5v4sT818Ov8PDjgZiHOwu42Qs+6bJys+ObxDpLioQbg
         Pd8N0XdDKhq7+8Byjv15T6ee7So8d0zhYMduXv4CvlwzKSXr8AEVxp9eOcKJ+c+/I6mb
         vw1SmhA4V9Nt11UYPU52U3VfUxyd9rAV4G99AJlE6FiuJnWXPKIOF+MYJCcYTtCDaR+P
         NForSQvV4CsMADvbJTVw6FqjnSVODJsIGfJCevz6vOmdXAtiVMB4eEpBFSK+dyK4EhZP
         YZgA==
X-Forwarded-Encrypted: i=1; AL+hErG+j94OcvlyYnPpGqa2Wbjwee7zgth7SOGZiClSDV8ICbmLIlKFr9b+4JxnjdYvO0/U4k832RVIumXH1so=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9iN+fR3k57eswlUNmR2azLAlQU85lgrtFXYYnaCypUM0cA3YQH
	7BJmQXcqDUwmy+crKWT1YAj0Qecs7lgOOi3C4BTkESU3ekUOnq/9X8Kh
X-Gm-Gg: AZFdTZflX/ZDXZEWabMWhYMKhseaJTHdVOIXZvyJWiaAnYayz/3bJtZ6KvcaEh99KMf
	KNZg1AztuG2wW+YLIQx7INnixnhNsnnF40lxtRQMUHwAB4vM6WH79RgB0cwn6CNRKgZxq5XZ2V0
	ofNzllUrvIwxSeIeksuDH5uoh5ovu2+PNBItrIiAj3Pj79q6DhELEqUDvlnCC6XcH7TEMbxotrO
	JPVHH4d3ipnXQ6l0h6KUafSzKHmzrO08KaBGqFOBwXw95w5z83JKazmUA2G7itYBYjuoLVLYHCZ
	muAAa8a1zz8+/RN/VhbhpeWFmRBObCRc8Qz153PVIzhXHDzFTUYIsfpp+sMMoI2gfwHZYgr3qtk
	uaEjLzw3u1b5kZBFUf+L1zilFNjjC3DGrKluzuCsTy9BnG0ALNsR8iA3mpgO8Q8rlnw8TK42L08
	B6bkWskV/iUI2XejjuRKwTRjsqHcUBjdHG4liGBwd54BgG0cwXq8ubPpsg85MdPRFu2t0o3eZ/P
	eYuV7d68cybA+KVKhDxXPJfNHQXVAVFHpKRaVFvdY7Hk3aWjBhhVosl8YuYqbv2EgEA0XCePjH6
	Dy7aqqfNKsXh1TOvEJ6R9/vUuiaAqKp6THy/eSyV/fwdMDXkNaf+oiU3zUTmIscX
X-Received: by 2002:a05:600c:46c4:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bb888106damr844364535e9.20.1796238028776;
        Wed, 02 Dec 2026 11:00:28 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc9f80c59sm85003845e9.1.2026.12.02.11.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:00:28 -0800 (PST)
Date: Wed, 2 Dec 2026 19:00:26 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, James Houghton
 <jthoughton@google.com>, Andrew Morton <akpm@linux-foundation.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>,
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini
 <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe
 <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert
 Ou <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh
 Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Steven Rostedt
 <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
Message-ID: <20261202190026.2b1de6dc@pumpkin>
In-Reply-To: <e4e5bc3c-0988-4164-87b4-039c451c9530@intel.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org>
	<b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
	<20261202174146.2a41aabb@pumpkin>
	<e4e5bc3c-0988-4164-87b4-039c451c9530@intel.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 10:07:13 -0800
Dave Hansen <dave.hansen@intel.com> wrote:

> On 12/2/26 09:41, David Laight wrote:
> > On Wed, 2 Dec 2026 07:24:13 -0800 Dave Hansen <dave.hansen@intel.com> wrote:  
> >> On 12/2/26 07:04, Christophe Leroy (CS GROUP) wrote:  
> >>> Also about the masked user access path, the principle of that path is to
> >>> be branch-less, the whole purpose was the remove the test/branch from
> >>> access_ok(). With your new check it is not anymore branch-less    
> >> Branches themselves are OK.  
> > Sort of - unless they get mispredicted.  
> 
> My point is that misprediction alone not the problem. You have to pair
> misprediction with an attacker-influenced access. You can put all the
> branches in the world in to a path, as long as the attacker's actual
> access is neutered.

I was talking about execution cost not speculative execution issues.

> Look at _inline_copy_from_user(). It's full of branches. But, it's safe
> because all of the paths to raw_copy_from_user() (the potentially
> exploitable access) have mitigations.

I can only see one (x86-64) - and that should really be optimisable away.
I think the code is basically:
	addr = addr > KERNEL_BASE ? KERNEL_BASE : addr; /* cmov */
	stac()
	asm "rep movsb"	/* Aborts with rcx != 0 on a fatal fault */
	clac()
	if (len)
		/* failed */
In the non-fault case 'len' is %rcx from the 'rep movsb' and zero
but the compiler can't optimise it away.
	
David

> 
> All of the paths that lead to "goto fail" are safe because they skip
> raw_copy_from_user().
> 
> The can_do_masked_user_access() path is safe because it masks the
> address (mitigation #1). The else{} side of that check is also safe. It
> has one path leading to "goto fail" which doesn't do
> raw_copy_from_user(). The other path has a speculation barrier in it,
> which makes *that* path safe from bad speculation too (mitigation #2).


