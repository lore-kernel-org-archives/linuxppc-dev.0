Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4AC606A32A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 14:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lP7+Y+4Y
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf3fN1Yyxz2xLf;
	Wed, 02 Dec 2026 01:48:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::429"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796136492;
	cv=none; b=RKAtsChT+WeTONtyhSglS9dtcLXue00Kj3lskQX43hdnn/W8yUnXT9tKYAyWBpsSxQdpR+iA7EGh3M74WLdzJ3BvZRfMRhScvC3u/8Op/cOUW7LRyzmwfVx2k8O7Qgo+D7YYxKxzQJk8jVq2L41c8ssC462WVCTk70hpkzKJmhjen9HqWqCOH4F5Z4sC64mu2zZzVqGbRqyFs9YXgskwtMVKTzHUSI2dA02zd34DJENd3Sw3TO28MQ+Q7m1C8hg55cqd6IzzulQf9QkpQRXzdjnoOIMyx2/HS2mf7bXsNn3TXQAFBqOWmhm7DjGrEnL/ww0jI3r5TCRp+H/tlUROKg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796136492; c=relaxed/relaxed;
	bh=Ub48uf6fUfr3uRLhcRvfxWY7hnjXOWOcWESuQDVS/0s=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=c+cXVZfE4hm0WFhzZQm8iK8wi1jczGyJGR0UF92e40Mc4HqC0kF7gEW4pEWprxfo/dv9AuwjVumfyoe9kCOXGbKKIzqUUHvCAH2n4bBnzR/m4WIDzNXlZ6shRCmXbWoyIH9Jd8KZyWWK+ea8/ri5UXXNWTRPEUZdI1J5PhO8G+jnhki+QMm5qvOAmEkGb++oPkUchfP8cQQyZXEwrscmTxLy42f1ShLC3yklGj3Qq9xYaMVtRqbahW+XJvQnhY4C3zyzybSZAuBDKs7GHvQUSpYF3TUO7ElbXV97UL5OaG4eb4ocxV50ndSr+mwh892iJOKPVy0BbHxBdKQzWpgg1w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lP7+Y+4Y; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lP7+Y+4Y;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com [IPv6:2a00:1450:4864:20::429])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf3fL5hKGz2x9N
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 01:48:09 +1100 (AEDT)
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so7564756f8f.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 06:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796136486; x=1796741286; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ub48uf6fUfr3uRLhcRvfxWY7hnjXOWOcWESuQDVS/0s=;
        b=lP7+Y+4Ym8FDIBzBEnjH2ZIc6AvNQyy0VcUdh7ak/Q/8Ub8echjeEf87fyMivzaXPj
         Z/nq/H/klVHhd28nb3oxxkbuaQCAmh2zjUV0mSyn0FPscWzl47mC1qTT+ExOcCjkl0K9
         V+32kaT/9MJp/nkRD90joO99qXU9JTwC1d9i7LN2AG8a6q1L+b6QYD2VWcJmmHOh6QlH
         3H4ctVA3qWAQMXVwE4ZRmBEX7uU/cb5iXdnQSnOKlLAHlqVkzLMCU+2LejDnbTEAN9P4
         cl28GQMyyhr8LL4ZtSCfWRg/Ohb6ymHftB666jPDhoiWOiFBHMsrCD68lxPhrdQJMPG5
         z6Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136486; x=1796741286;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ub48uf6fUfr3uRLhcRvfxWY7hnjXOWOcWESuQDVS/0s=;
        b=oSoRghIe+PK/d6rf62mJRyJ8ZQNZMD0x1pVX/ZsXbQJPPC6wKex1C1Sdk3XQUsFCXj
         RBZ4V/Skgf481DtcdHX5iZo0IuR96xW0lQoJZVd3umXiR+MA5E3G0zDw/XmrR/0jGYF6
         2XdWp2oRQuDgEcvqRqpqbXdPpC4GAtnxlBhHLLEJbMgevMbtN9bQ1oqZPmqgwTczqRFX
         8nzktwsXFCqM5ei5fJclUEZ/UQ11j04ofPc0dmdH1dsklUtliSdkVYbmdSIsnm8gBSlF
         TIgh56evIY+nnzPrjt7Ua+eK4HeTQSKSnMD9dmRgy658WXTmbPWFcGc1Tg9/7RxR8USZ
         UYcg==
X-Gm-Message-State: APuU4Z+XlMWHtSDFgM2WF6Ie6+HzsjgIWfrfuMmX53JFHaK8FH0bD+OR
	oLLJMeREiMrZSXzAMmHQ5xzyO9yULu1H0bnQzL8m04J05zlZY/tM2EnN
X-Gm-Gg: AZFdTZc/mgd3nwZ0unwY57GO8tYXeMeo3TcnZrws0x2aRyCwbOX9RDDDa9vw5GYHE0e
	X9/zorxocFThRXM5+28l12ZDZJSRviac/pOg/diXcwDGP8ZUCrMCsBEhOq8Bawnn/XCI5ZGrKlD
	hdj9nfiQ573Z0n9NKdPX/5zcxwXvpye22wlHBXHCKOzyV4gBdH/6OtMfglgmaxkaQHD2Y+wLYqU
	nvjgFevz0lS2yWQipb+foDprwGMMyGHtjnWV1kGc+bh2sDVzXbKiMkNqzDWe/E0CwKidJYpn1i9
	OCVfdXhfJShaPG1PDfFnhaogFlTrEvVpPW7f/xs4mtemPogsCoEdQ6s8OJZLabLtxtfBsJSUuA+
	C7qTpFYTmqpDM4MFzSxvgEV4kmVW534kUEPFUrgNRcCCuAruYCAyd6kQFUIRzexqBcbntTHECDX
	cUWwqBUwF83IFCDgyQXs2DdFgk9iOVI2fNtXFZEufFdQskM0ukUGcdH0tQ7F3cmmNCZAfdcT8Vo
	4nCJeGERbAieIei4e2zpH7jaHaWyoF+3JakaGFNDXT/2t8dsYe/0FI8Mikfczaj/hBMQiZXexCa
	ixXWe8/JSCdRVe3K5BrTo3IuUhPNRBPNrer6sTpd0JIUJG7am7eMY49afB+7c/t5
X-Received: by 2002:a05:6000:4304:b0:4b7:6d41:f12d with SMTP id ffacd0b85a97d-4b76d608a13mr49315445f8f.27.1796136486278;
        Tue, 01 Dec 2026 06:48:06 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm72272046f8f.2.2026.12.01.06.48.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:48:06 -0800 (PST)
Date: Tue, 1 Dec 2026 14:48:04 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Nysal Jan K.A." <nysal@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org, Jeevitha Palanisamy
 <jeevitha@linux.ibm.com>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)"
 <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Nathan
 Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, Andreas Larsson
 <andreas@gaisler.com>, Usama Arif <usama.arif@linux.dev>, Kevin Brodsky
 <kevin.brodsky@arm.com>, "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <20261201144804.6a0270d5@pumpkin>
In-Reply-To: <aw7LJHdBGG1IOY5S@li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com>
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
	<20261125174035.1412724-2-nysal@linux.ibm.com>
	<20261126112714.021a3e66@pumpkin>
	<aw7LJHdBGG1IOY5S@li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com>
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

On Tue, 1 Dec 2026 19:22:06 +0530
"Nysal Jan K.A." <nysal@linux.ibm.com> wrote:

> On Thu, Nov 26, 2026 at 11:27:14AM +0000, David Laight wrote:
> > On Wed, 25 Nov 2026 23:10:22 +0530
> > "Nysal Jan K.A." <nysal@linux.ibm.com> wrote:
> >   
> > >  
> > > +#ifdef CONFIG_HAVE_CMPXCHG_DOUBLE
> > > +union __u128_halves {
> > > +	u128 full __mode(PTI);
> > > +	struct {
> > > +		u64 low, high;  
> > 
> > There seems to be a mismatch between the register order that PTI
> > assigns and the one that C uses.
> > It might be less confusing to swap low and high in the above
> > and only use 'full' (probably renamed) in the asm statement.
> >   
> 
> I can swap high and low here to indicate that it maps to the big-endian
> register layout if that makes it less confusing.

But AFICT it doesn't (if I believe the AI from google for "ppc64le lq word order".
The high bits (from EA + 8) end up in the even register and the low bits
(from EA) in the odd register.

I suspect (as in the other email I just sent) that when you do:
	u128 x;

	asm(... : "=r" (x))
you are getting the register that holds the low bits of 'x'.
But you want the one containing the high bits so that you can use L[]
to reference the low bits.
The code might appear to work because on a function call the lower
register contains the low bits; so, if the register isn't reused,
L[x] will be the high bits.

You might be able to tell which registers gcc thinks are 'live'
by adding one to the clobber list.
You can't add one that is in use; so it should force an alternative
register allocation.

David


 

