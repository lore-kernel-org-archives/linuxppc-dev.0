Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9EF606A32D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qmjic3tU
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jflXZ5Qwyz3cHt;
	Thu, 03 Dec 2026 04:45:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::331"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796233534;
	cv=none; b=Hgfhgiv4niXAqz97I+RS2GjbZm8k6dEhUja5cjVmT/lwlBQ2RpwzG4Q+swVPlt5P6XmcgUU86GikioOvWuNKrUvcUEa+DXqOX9p1pbd6YcEC5RY+6p5JlqveHVOY5oycCcTQ1vdnD+jttXx4oPOoJKLi6ZjdQSMfMCvivhGDmiG/DUGehj/BykEauqjlFJgzniJfqoAKKVIidlcuSXh01ch+oke89jX+aL5UUli7hGxE/vHTh/2fptBWCZibvMRs5hxM6235v5479/kPy4D/kjKSCj1It2SJRZIOU14Gh9Iz2DLA3rsladn5YE+IBgprMnvPKhTgJBpB5+NpCrYbPA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796233534; c=relaxed/relaxed;
	bh=/HCnfct9IyxqDpBPd74+CXnE4R6N3C8fwGo026I2bCI=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=NPacZtuf1Z3/ljvvFEr0gPaVlan1q1jwPPsmdqQvRwqYmzk1gcVwAlnGDK+5bl8qrjGF01mpxyksfzmAo8/+CMpiQySKnZ8kFX/oOJBofvnX1XkQQvX5WTSszfCFMnMAFdXporMbdu4vPqF4qYb/sAOZ/FcXp26T1TTyNytiBCTt0TjSPEIMdeeBrsIjD194BrwQaPsN/orAhpg77XZgtYucjI+cVUa7dy2UCP16Mpq0qGXulsAA4AmZ7mqqXbiK7mYTO0+FleKJsIzkk5nbXzJi21lLviWWvYHJj8+cpPN6+3Ed2HUgdjIyftvnmZZfmv9fchqN+EhKjXpOSXFxrQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qmjic3tU; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qmjic3tU;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com [IPv6:2a00:1450:4864:20::331])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jflXY5KMlz3cGw
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 04:45:33 +1100 (AEDT)
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so107244415e9.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 09:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233530; x=1796838330; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/HCnfct9IyxqDpBPd74+CXnE4R6N3C8fwGo026I2bCI=;
        b=Qmjic3tUHU+eqYSzwyK7YO0U+nlyMpy2jzkxyF1hKnvUnrHtmKKGSw3TSg1SGnkNlX
         HZgOAdWLHYAFDF0wgSHTElIAQGaXxnfP7/4usriiD7INcHWEIAGBY+7IzgkCD7r6JG8S
         b+6tyjxRxFZR5Xwwy+tYDVSas+MEpnxP5EDU4RdusZMUh46HK3IReDWBAsYF+xvqbXxC
         o/L4HQpkTOs2Ml0wD25I2fHBxh9+e2PFNOVvHG7t62ScKBDHCOHWPOcQziP1EodFV9qk
         q4UxQ5R0sQtuFtqak7YJ4JfuKcTZSgp5oRbojJUBtsTNnYdobtGdMNtge82bhPETcMCS
         koQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233530; x=1796838330;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/HCnfct9IyxqDpBPd74+CXnE4R6N3C8fwGo026I2bCI=;
        b=uSvsp+rwGnzPvqyhiz6FlbIYRMEnbbZq2fXFW2W8VdG0gTRLTDIRCJwZBlezRFtSCQ
         Y/04sC7w/oHf3ha0PDIxM1eEKB3x7PWwffu/iZzKmmjLlUgBTUPpAF49WnPRro24SyFi
         fE+NWKaktZ5qDyjReGqw3zitDUWpGOPwFsDBVW7ctK5JwyY6iYBa+aijbYDuB3HeTUBl
         SielOGL9I6n7X/3BRp2A9XhAs2UvMXt3iGZQW/bcg6lMNLYFoj9VeTMgmPS/sQfDPh8p
         NU7IiC5JjpfbKC7N3PYv6pvJ/gixU7Ko1NO+hx8Xvd7+56T3segWsyuuz0z+k+fZelVC
         5JzQ==
X-Forwarded-Encrypted: i=1; AL+hErEmg3o1IchBGW9chfBnOFj6oZIHutDHsYToLeWsmlHj082nUh/QPvIJ2Zux/DFpSPHjl12LKo5sJqC4kIY=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9VhapcoXiuz36VGKMRjE5y2bsZ+jPvwqgSSKwfvmYT0+gmifHx
	j7EkQd/BaAAo3WYOcuIZ/sImw2ONQVu0yWY/soXqY4IFfqBlMvoxnLW9
X-Gm-Gg: AZFdTZckVsAxSbadFRRZbdtkHXeyRw6bQ00266NT1Zft7P3BwqOjraeJ6UWWlIjgJ/c
	b+LzkuXb2dKgLdDebLASKmwrrQjYYeJDqkrMYz36sd3gItVd45Z604+jJQgouejUJzismcMQZkz
	m9kjBO6gHOX43d9tv1Zn8184j6PZiM8kNWB0KI0zZoFsvTgfkHBNX1zvWsx9il0j+tubGJ2h80A
	0s6nncnzThRYNKZO2baC9CxSygRP2fjLPHZKJSd95Jldzmk9fbF+PN0qOIWULnyu0ncpTji/2PH
	y1o1CTn9ezvkDNNffpVKoqSiwzTFWuCz5ICf0v6Eqzap6DG/WDl50I+MFsXJ03t96hvZ8IGaw6r
	3Lm9bDa5FN4z8CxnCq+UhK/15FjEKPPVwBU1Jp+LinG4dOCSvm+fR5LzRHOClMJLThJ0NWfnEDu
	ybISxUoTQzNDPKUJE+IidGHHiJhElqZZmHsQvO82XsFzVAiLO3JWQg+zkEvbiDfPlKKrANp3BL4
	h2B45oV48wEqcNwZ3/dexeuFCkLsXhQX4P/x7HT2mi9JbPvAhqzNM2P1ZeqkZ+Yz/I4FMnL3bvF
	kpyg44ukGQhnWsaQX57fafpAZQu0DD47/oq3oInjTwX94bVAX1w/jZoPevlKDNWV
X-Received: by 2002:a05:600c:4504:b0:4a1:9078:911 with SMTP id 5b1f17b1804b1-4bb888284d7mr841005575e9.31.1796233530119;
        Wed, 02 Dec 2026 09:45:30 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0032c82sm4056485e9.1.2026.12.02.09.45.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:45:29 -0800 (PST)
Date: Wed, 2 Dec 2026 17:45:28 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: James Houghton <jthoughton@google.com>, Andrew Morton
 <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Arnd
 Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo
 Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens
 Axboe <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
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
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
Message-ID: <20261202174528.6b8c9ee5@pumpkin>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-13-jthoughton@google.com>
	<aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 17:10:38 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Le 02/12/2026 =C3=A0 03:39, James Houghton a =C3=A9crit=C2=A0:
> > __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> > access_ok(): they rely on the caller having called it earlier. That
> > earlier check may have happened in a different context, e.g. KVM checks
> > a guest's memory slots when they are set up, and then accesses them
> > through __copy_{from,to}_user() from whichever task happens to run the
> > vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> > these accesses.
> >=20
> > Add uaccess_should_fail(), which combines the NULL current->mm check
> > with the existing should_fail_usercopy() fault injection, and use it in
> > place of should_fail_usercopy() in __copy_{from,to}_user() and
> > __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> > should_fail_usercopy(), so only add the NULL mm check there, rather than
> > start injecting failures that some of its callers don't expect, e.g.
> > __wp_page_copy_user() warns if the copy fails twice.
> >  =20
>=20
> Instead, shouldn't we try to get rid of this unchecked user accesses=20
> completely ? Linus started already to try and get rid of __get_user()=20
> and __put_user() completely. Shouldn't we continue in that direction ?

That and the abuse of those functions for accesses to 'dodgy' pointers
to kernel memory.
I think bpf does some, if the pointers are dodgy then what you read is
garbage and IMHO you shouldn't be doing it.
I think the problem is that it allows arbitrary code be added at random
places in the kernel - where nothing has checked that the types match
at all.

David

>=20
> Christophe
>=20


