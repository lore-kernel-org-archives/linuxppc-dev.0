Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AED5606A684
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfoLp2KH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jflSK3z1Kz3cBb;
	Thu, 03 Dec 2026 04:41:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796233313;
	cv=none; b=GpnidiIGAVEC/1CwwY3XMtVpwn+WbCmSacGSbPht8o5VWq2IMTnQ0M2xBgUDzTPeBlz05f7oA1F7plHQAoDE9d5VH3tJ76JOyMwPnMyJA/7RDDTP3i+wFEOq8VeCBbALyDKH3CUuEJK/zse6BUltNxj0zx107+W/qmT+lxc0pOvwTDn/J4GzReopeJpgHoBeRFKoB8qYWr7RSUqlkYkD453SHJ5KoHUa+bRBRR6JyrmgThq0LXjBSR42PZeTlhPTvk/nTxJfINeK+/HOC+zZbfNmDerPIeY9T8hi/aU5f/KrkuJ1OwdqISUg3HmLqmoYkTz9AXCBaaB8qhx/ZIcHKg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796233313; c=relaxed/relaxed;
	bh=pM28KMoe8Q0tPhUdyP4mXyIlBNFtRGaB+TycHkrIdF4=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=jZfyFPm9nXoD6ZCLK/XKSLvCM9htQNQXLlTzDFRJQ+iaUkGWUhY2Yz6Uy1q4qhSjgtUOU0NffQ8gpksMOvZIp4U3DMLaxXFVakZ8PFB8LGpYsyo+iW88mrFQAH2mQq7+krDtxvNDQku4JnbAcSvY59RAkk3MLnZv4VvuKuhchqn5UsmZxSN0nhjQDAr0xkG5N5TR8+2wnrr3wx3gA9PRno9UfTmlSuK80bP6fpIdea0I+80ubh3HaYqtvyC9fe/vjdMV5UKQneyEuy+ODsSz6f0Hg9nXY73+ks20gqCFP9Y/SkkB1mn2CkFBYnqwopgjDrELZICwlHC725WkQYPA1g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfoLp2KH; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfoLp2KH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com [IPv6:2a00:1450:4864:20::42b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jflSJ3MMJz3cBW
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 04:41:51 +1100 (AEDT)
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso8659033f8f.2
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 09:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233308; x=1796838108; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pM28KMoe8Q0tPhUdyP4mXyIlBNFtRGaB+TycHkrIdF4=;
        b=CfoLp2KH0VZQCO0ZRCfDN53IF/ut4UM0iTysZ9P8cdRd2qRokQbS3oCHBocUNmzmxe
         2GxSFh1mtKiaMrLYzA8Fq1654w0WjYuSXghEuhdr1gHF0C54IbvTaJX0FDSuEh9XeJDh
         089cV71pyzxlKBh2I9olybPOmkgQmOJoc5/PUEBPiafNkA9i3n5B27Qq+f6CF7ts08dG
         SkbqN5rVhaIgK+nOsqyL4zb3T/GU4mJ6GwcwNzNN0YhcreckkKR3Cc1b6zVXSk97dyyh
         Pw/d5IhNuGVEtHO9KpQS4jd63ofs71Ch9isAmEzTsdEH6jZzE+mFdvIP8zzDPe3aGjYf
         0TlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233308; x=1796838108;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pM28KMoe8Q0tPhUdyP4mXyIlBNFtRGaB+TycHkrIdF4=;
        b=KfBrAPWYmUFi3LKNJ8fM/u6UD1WKQFMxzKExq5W2BWioOi3ajJ9YD1skKxImiUHeCw
         kiN1UcnBq0pIVeku5Kn/QeH7keJo+Us6UAcPnmDMUT5HZvRVsARsPx5A43GJuWD8zKJk
         7/aR/BbgKDaiLtVsW61GLAH+YEByOw2o//VZXyei8hw0sqAXEkjqSvqpNBw6UxEcd6VX
         1ukWxHr2D93MMB8YX7XGSloM8rThCdy9rNMPMM86guIQukVheeq9PY12JYfphlcPS2j7
         huiMywQBm+fOpj9zc1CFNKdu2Nbz+i1Q7Fg8ToDwi/fbQWGMJvvE8jkZrw4M8ZRmwItb
         7yJg==
X-Forwarded-Encrypted: i=1; AL+hErHdPoyP/fYF51LX1FwGSV9nm7yUw9g/53P47PnZtzKeA4bBluAvBgNQgMcJjoDUKKZBjlFgVr9YtvqyJuI=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/aXPBihRo47xklJnxpk4X43a5xaaDVAvdu1tqKxueDAGQi2pw6
	O/bImSmgdE1M4B/7ysCpCxLgQR8Iqi5K4DDau5JSPFaBEKCoGYiHjeOU
X-Gm-Gg: AZFdTZc+CGe6BAcCvtaLSReLh4JOn1oLG6MyOQ5q73boaExFwj00Lk2bRpED8qQEkC3
	my4FOdvbz7PlM2HxYS0KgREq1xkCaiRGefs/H0zDThNqH+MTB/r+bkzIAUh5Qjbqs9gMGA0z7/z
	llGU+m4xNpjgCeYlWdk7rVv7YzoxlSZxIlAc/aD7Xug65mxfjDyPZFSQzMqWgiVkAqH8jfibg9d
	PNkHqWd0EMyLkHTBD491YysBm+xZr3sb84CAw4SWVWzsnzBkoD6M8aCKabkdFBz0BwUxte+Mi8h
	CQL1A8GOSGSpNf7tFrBeBxk5ZKI6Tp4oppIxHgvAXj29nqTgzON7bFx4rZHhu1TATna7YrwhWEm
	mfPidsFx5EYM/qT1ZStw7NqYVDNEYvKl1LGJYlgWL75YBqeUN4NdDirbPC0FcP5oB0giJ6dPz19
	n0Y/pc8VYWQjqdMvZgGPgl7ZHxGouDB268UyvruF3hfAUr7XdkyZzR+/hIEXk7qvwg5O5jCLMwB
	1eHJUjAawjRY+o4Ymj5+hDfH07tcia1kdR69+xQf4mrNw097zvj1jjaG4xUzAP1bLmsV6FW1fpX
	JEsI1SWw0MHLCF4pRRsVjcNSDi+5PhsmJ2p+eOc5pLd6W1Wq6Tmt/ZDAS8xaD2Nm
X-Received: by 2002:a5d:64ef:0:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4b3e60516a7mr66762343f8f.55.1796233308128;
        Wed, 02 Dec 2026 09:41:48 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm54842436f8f.54.2026.12.02.09.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:41:47 -0800 (PST)
Date: Wed, 2 Dec 2026 17:41:46 +0000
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
Message-ID: <20261202174146.2a41aabb@pumpkin>
In-Reply-To: <b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org>
	<b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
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
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 07:24:13 -0800
Dave Hansen <dave.hansen@intel.com> wrote:

> On 12/2/26 07:04, Christophe Leroy (CS GROUP) wrote:
> > Also about the masked user access path, the principle of that path is to
> > be branch-less, the whole purpose was the remove the test/branch from
> > access_ok(). With your new check it is not anymore branch-less  
> 
> Branches themselves are OK.

Sort of - unless they get mispredicted.
They then cost ~40 cycles on my zen-5, and I suspect that is typical.
Even without the spectre v1 issues the 'masked' variants are so much better.

Oh, and then there is the cost of reading current->mm to consider.
That might be a cache-line miss.

> The problem branches are around access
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

I think you'd need a user-controllable address that passes the access_ok()
check but then reads from somewhere the user isn't allowed to access.
Unlikely to be possible.

David
 
> 
> I do agree with you about the code size concerns.
> 


