Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94594606A33B
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 22:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O1GIG4nb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjxRx1jvxz2y71;
	Tue, 08 Dec 2026 09:22:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::433"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796682157;
	cv=none; b=YdmZcL+7qSF9e30cIaVn++6igvPIlk06WAnv/xc4zrkDEsDgF7tNfR17h4DpGRAvb9Wle08QkYm48665WV/nirwISLWXUobWRg69zyQRuJ33J99mu2panvfmgeRn8weW2GZzPKBPmfbiV4shDWHljogxIJ4NgW19urzJZcK5Jp7vgdEfO39rtj2ycCH0eCKrukoBDPxtFK14rZfU5GfsqRQD1Sp69eTXyDwuUPB6cMtsMr0jIXLdqqldOdNwgoGvDnJ/xIVNok0Qin6bkPl5laNIXnrXFpM4dUUWj26GQyamkDqr0Wy2gpPF2uzp0PBQkrWOk5KHu8FRwlZwtlC9WA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796682157; c=relaxed/relaxed;
	bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=U3bNTPUBt8munl12YTDEEbZYKXPDB3t/StHKSyjPQ2aXH5qBbnbjd12b0DebKeq7kaCX/EoaVjxCKEksbCNLJi/LQ39mzjeJUo3+V4GtwtqHVxdcDAwXNtizxhfvRT8+jsdSw4iZFtOjhHHR0MtSg4ozpzrh+fGjvN7n/0YXUAKKqzTKbDwhtgXbScXW1jaZzsarcOntyOIsg/AY5GBJkDJiXoSEg8b42XW5SR0ers9Ub+srr/iJnfoV4IzpL1faWD1q3mCrVStoWSGvV4ES/mKRAIXV9TeOlbe/T8E4yy5qRijyjkSP5ZDhnf4wY6Lwk13+I/Z3NMOKUbiFOahGew==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O1GIG4nb; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O1GIG4nb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com [IPv6:2a00:1450:4864:20::433])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjxRv2Q6kz2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 09:22:34 +1100 (AEDT)
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4a42b34e930so3184703f8f.2
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 14:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796682150; x=1797286950; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
        b=O1GIG4nbvNLUnX2L4jvE9QIzh7N36mAad4msy7I6JnjaaU6z3GY6QT1LKy7yrUDb6n
         NxTFcG4D7UhIuKMeU6/Fscp6yRf+DwL3GTvrmE8LHpCOFJKqbjX5H8b77Z/cceqP8C8o
         A7HuGkAWmpmkyqXTQAhlp8MlugNk8i0Pz3XrtY6d4JEpvM4nCvSqrek6heVQ6gFdbW20
         CiVT3uIDfaFzXGNqSv2YCrdab0lggpSJj3CYXMKBdD+QFGDbcoSkkYP8ooCVjUY0dacA
         9OcNdOuaeRjPb9Koxo79LXZYW4Wqaml0mHltKw+sVGeZZsAg1QfaV1SOMi181nqNIqLk
         hQqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682150; x=1797286950;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
        b=17EfFjttlxMcM2oCNGTOuMP3ppFFVKOTXT8lQUDaxyILS6hw9O4ob40sqhI25arsOo
         pfdx+SWJi9DzeWCpgERzcekxMHqJ+Rl5F5HuX9g7anxddhTGskAuaqz8HPS8XWfMImQS
         zpIRDgQmoKAbXAHC7Q/6d4XoKrtVLX9OR/kTvK6a4f+ysvQq96J0YLrDjv93b6c7BNF5
         d8rAMLTAJAryQxgLyxvqv5QKh03RMd81AAmylHEK90vSaNN4bH1HCadeHkj+2S8Aa2uR
         obqP/2ARFjeTZu7EAygnxCeMqDJa7pxcllTwH9nLXT2Ou0OeU2+uX2lTyNM+/12754dZ
         ajAw==
X-Forwarded-Encrypted: i=1; AL+hErHOJ6Q/hbJBvGvj8e0TzZLjVu2Xg9dZ/8Q7OQLsLNOvh8ICNTHAVrAPjwJE4x7aNJHhevuNe2VVbN4HNK4=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFX8xAJpacUAbI/udX1HIKPw4WrsiU/uVctTRzsJkcQIPq8BP95
	OfnBr2szUJUlVbfmi5Vl6s2kwzL9sS9rZPCZO7SmHEDpPVl1eI88a0Ip
X-Gm-Gg: AZFdTZdocu+5IXQnxWonOZpjAsB3YDeVToJBcGjVP2Wv7wd2+2p+mPCctZcg1HOrB7z
	r+yXA5zug14JUewK0HFlx4wjm3pS5gj0cZZzyz1aKRdEp5075pf/Ba1iq4fcVBc8IpI/9v3OVbH
	w9a6X5JOJmezvORb0E4t4dmtQwQx2ZwqsPi4v5zNCBlGyqUKUKp8xa1iQ8NKlq9jL0g+TbF3u1P
	+x21oH5K7PGM4MohcZkNP6R6Mjgs3lCUF7A/D1MKC4gKNpFRN6rGnd0SSY+I9rtKdFrqY9MmjAe
	yWIk6QTk/+VHhd0tcJm3HTTk7MtMjYSeOK1eTG2dbHzEeeljBCPBfxLFRb4USZIfngy3cXTo3vv
	hTWg+N996X5aBmClNSyNZpC//CyR0tNL4e5WZaq3x7GtqfXm7tLQHUM3M1tdvHb8LfYsbisPwuO
	oIwzQYafQlT6L0uOttGTc+ZO9j4Kcvf0T/5A/6rZPAoH5fRIgEvUSY0iqguikbkcGTJYiBRDLEq
	lHZNypO9yC8ygSGEaH+swvON22wB/MygL6KHUtcYF7UjFjxbfjKL3U2VLZVkT+cQBxUcCgAIYd3
	u8IyrJy3ESV1UN+2qnbs39BRctIe/fAIpqeD2T/gOwWynoW+Afx44Vy35jqVcdtt
X-Received: by 2002:a5d:6f18:0:b0:490:88e5:92d6 with SMTP id ffacd0b85a97d-4d1ec63441amr22736891f8f.49.1796682150328;
        Mon, 07 Dec 2026 14:22:30 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ac3sm25251606f8f.13.2026.12.07.14.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:22:29 -0800 (PST)
Date: Mon, 7 Dec 2026 22:22:27 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>, "Christophe Leroy (CS GROUP)"
 <chleroy@kernel.org>, linux-mm@kvack.org, Adrian =?UTF-8?B?QmFybmHFmw==?=
 <abarnas@google.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Andrew
 Morton <akpm@linux-foundation.org>, Andy Lutomirski <luto@kernel.org>, Arnd
 Bergmann <arnd@arndb.de>, Borislav Petkov <bp@alien8.de>, Brendan Jackman
 <brendan.jackman@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, David Hildenbrand
 <david@kernel.org>, Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Huacai
 Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>, Kevin Brodsky
 <kevin.brodsky@arm.com>, "Liam R. Howlett" <liam@infradead.org>, Lorenzo
 Stoakes <ljs@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michal
 Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley
 <pjw@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Russell King
 <linux@armlinux.org.uk>, Suren Baghdasaryan <surenb@google.com>, Thomas
 Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>, Vlastimil
 Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
 linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <20261207222227.0c03ae0a@pumpkin>
In-Reply-To: <axbcpoFlFd0Rrliv@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	<20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
	<20261203104925.77590A0b-hca@linux.ibm.com>
	<axF9BESVLl_aMnLm@kernel.org>
	<3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
	<axasUJOknSdOWZfc@kernel.org>
	<20261207154905.27838Ecc-hca@linux.ibm.com>
	<axbcpoFlFd0Rrliv@kernel.org>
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
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 18:19:50 +0200
Mike Rapoport <rppt@kernel.org> wrote:

> On Mon, Dec 07, 2026 at 04:49:05PM +0100, Heiko Carstens wrote:
> > On Mon, Dec 07, 2026 at 02:53:36PM +0200, Mike Rapoport wrote:  
> > > On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:  
> > > > RISCV names it set_memory_rw_nx() not set_memory_rwnx().  
> > > 
> > > True, but the essence is the same :)
> > > And I like RISCV name better.  
> > 
> > s390 would have named it also set_memory_rw_nx() iff set_memory_rox()
> > would have been named set_memory_ro_x().  
> 
> > But maybe it is only me who sees some inconsisteny here :)  
> 
> It's inconsistent indeed, but unlike rwnx, rox can be pronounced as a
> single syllable :) 

sphynx is a single syllable, rwnx isn't that different.
It also depends on your native language. Never mind Eastern European
languages, Welsh has crwth.

> 
> Do we want to vote? :)

Pink with yellow stripes?

David

