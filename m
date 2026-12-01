Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A957606A691
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 14:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECAlRjod
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf3tR2JS9z3dVH;
	Wed, 02 Dec 2026 01:58:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::434"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796137119;
	cv=none; b=ERHTreJhQz3ZfpW4KnSsI/QcAutjtOtrZec00e83KXWjy8apOS6clJfkYzLmTrJ3ahQa5rsZXDGl8z17VTVlfltEOVyIH0i1TRpK4uLAXan1zO4OuJKTWcr5Cm5aZURI3dnWMyo2UXvOOQsG1RA6uD9LAmFmE9R014onxnfGM+ssAEKcJxQjf+cAITcpqWnRVVNmMvCfu6gGEGMkcVr1fxLm/c4rwS1V32jKzGQhiiT9yhoWDmtSSdph9VVm8l2BClNLnbfm3RTXhsIykINgBNMSAMQWJhRQybzwOHTJG/ipXx6eE6hteEhnCWKdwO+noOWYIzeu3ObAZKdzKXv//g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796137119; c=relaxed/relaxed;
	bh=EC0ehaQVn4VUcvXcOWBfss86TQ5nCPEQxdfoepXA5Vo=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=PfrkWzddaLBdvq8eJKKin6d2kfAygdeh4FZY8rag6M0gEk4vAiBrXgxXmOG9VdjYm539tdUXgtmflSJKYwTwJAMbrWxofhkn7Ztuzep+gaECAdclA5TK/cFIN7Wvd0NVu/KWsVeobHWBdAbqly/+2Vgp+6Ky6UY+9Ul37C2Hs4OvTct+jL/iwi8awbrZywLdd1czWob8qJt2Zu6kh4iMVTQOTlUJxrYlSqZs3it3S4TTdHbSCEno7GF7y7xb182rAFntAaUUs0dUae89ftqOQfHja8OSMKTAUh0C5RRzO4s7/pIBRVY7i2LAr/yJsuxhooaul1Xyc/Sb83Upubu9SQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECAlRjod; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECAlRjod;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com [IPv6:2a00:1450:4864:20::434])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf3tP5sHzz3dTp
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 01:58:36 +1100 (AEDT)
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4a9be758734so7570102f8f.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 06:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796137113; x=1796741913; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EC0ehaQVn4VUcvXcOWBfss86TQ5nCPEQxdfoepXA5Vo=;
        b=ECAlRjodJQZIxvSMz4Wj4OfbF0LGVIhNE45AeCs2BsyPAuMuP6+D82KQHTX1V4vcTc
         kLpAOD2Izht1jmn06ca1COlwcOfHd12VxNo7GJAHmxhB5KkozlUbaIr+sYhJ8ehL3Ry9
         /oY3aa1P9/hoI1BALWrkOHl7Nby/8vbLus6iglgRvLAFxXPNDHevpP42dMsqmixnqGPn
         glAkql2vV2Skyk5QgxGjSHBIc2AF6il78O66TqWXVp7CIshrJSioaXCq1W/7PdTD5f+Y
         x0u3MEYrkhLXMmR0lyE2qXfuIQHwS3UL3NtQlpAyGKVCIwTwNq1slmxWm4Q7IKxtnf1e
         3uxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137113; x=1796741913;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EC0ehaQVn4VUcvXcOWBfss86TQ5nCPEQxdfoepXA5Vo=;
        b=KffjLop7mmUxFinyfhvrwuGZahLyu+WmbU3MygppyRqTWLMIC96GHD4Cw0YChptM1C
         +jIQsqrK6ZTHnIwy3CGbQpyvcmyS8+srLIVf0fhKlr2LNHYjS72J7jJkd3ycQ8iSsjZW
         ReyPTRtB4iir/8XXg8copDgZltjrlNroCG6CLma/OkBh1IhLmkn/GZWW+Z1qEkhT7D+L
         gGnx1f4hIj5Z5TAXP1a2GQ06hP/8oN/sGMCxRX62jH+8yQXwrpUoHGclV6grD8iAjdD8
         wKG1f5MpTMXLzLOdm2H61iD3iSomrosSr4kfP7oZl7vcFCFxSlw7lRzadCU8cWJekAOL
         aarg==
X-Gm-Message-State: APuU4Z9H37WU12DwcQk5Uk4fzuML8bT3BgLoK8DV+dVx4x6oq6CkVVpz
	Xt9haiDdOazKeXhJ+zbWmPLKuO4XYM8zZuNg1RFQzLiibwE3AR62DUJl
X-Gm-Gg: AZFdTZeYv+HlAkaA9WOTC8o+x0Iex5LiDoV57BR4MBrMmvD//UvYw9DxVy1X6ffnrla
	ZETiKihFC2KtgNZmthRzNveZ7dHWP4+dIlBPPPWd4IvN3ZCDaPUQTZnDStVMLox9IWSXCtHwgVS
	bN8/VEFiKFaeWBAjltXIDnWwa/TDLMKgVp7QtxC1PL8Pf7cg3yxa5PPsmNK24D/YvpE72J6HfFb
	h0yPyyNjm+nqZj8ufwsBM86tHlu67QWbJ6h3PRhFh6acXmjdCkFg4a0MsXlNkuqQuXYcHYzfJHM
	PPvF76ciXeglFNPC3RVp5KZMVwfY/c54OurMAq+BIAHz81/RbxJnniDhTB4i+AWEMGS+fxa7WNK
	wrAuN+jyvp4pIz0ezOHucmAgOhDJ7VW+/O3Rr7Fp7Vu3tVaRdiZ3dsI7rJQlFnNOMMFvan6h1a2
	ibuUD2Azdh9jXeDi5KAOQDox4lKHKxyi8pbb6wvKk6Q0BPkRZ4oFi8TZy2i7sH+RYxlZMp7KF+M
	pTyeTSVSiNbiJKEU8SF9asmjrbQsf+MaJXHdTED2t89NIVL9ZnEg13sBraQRhjqmxW7Bc4zylXi
	vhQpJZRdvJHpqHLxsoPc2xZwL+Vc3dcduHRw9JEqsc0r4bpE0haDrg6TCg405qpm
X-Received: by 2002:a05:6000:2c13:b0:48d:f95e:6e8 with SMTP id ffacd0b85a97d-4abab02d26emr68917770f8f.1.1796137113311;
        Tue, 01 Dec 2026 06:58:33 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d60sm72096675f8f.3.2026.12.01.06.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:58:33 -0800 (PST)
Date: Tue, 1 Dec 2026 14:58:31 +0000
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
Message-ID: <20261201145831.7d897df2@pumpkin>
In-Reply-To: <20261201144804.6a0270d5@pumpkin>
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
	<20261125174035.1412724-2-nysal@linux.ibm.com>
	<20261126112714.021a3e66@pumpkin>
	<aw7LJHdBGG1IOY5S@li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com>
	<20261201144804.6a0270d5@pumpkin>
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

On Tue, 1 Dec 2026 14:48:04 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> On Tue, 1 Dec 2026 19:22:06 +0530
> "Nysal Jan K.A." <nysal@linux.ibm.com> wrote:
> 
> > On Thu, Nov 26, 2026 at 11:27:14AM +0000, David Laight wrote:  
> > > On Wed, 25 Nov 2026 23:10:22 +0530
> > > "Nysal Jan K.A." <nysal@linux.ibm.com> wrote:
> > >     
> > > >  
> > > > +#ifdef CONFIG_HAVE_CMPXCHG_DOUBLE
> > > > +union __u128_halves {
> > > > +	u128 full __mode(PTI);
> > > > +	struct {
> > > > +		u64 low, high;    
> > > 
> > > There seems to be a mismatch between the register order that PTI
> > > assigns and the one that C uses.
> > > It might be less confusing to swap low and high in the above
> > > and only use 'full' (probably renamed) in the asm statement.
> > >     
> > 
> > I can swap high and low here to indicate that it maps to the big-endian
> > register layout if that makes it less confusing.  
> 
> But AFICT it doesn't (if I believe the AI from google for "ppc64le lq word order".
> The high bits (from EA + 8) end up in the even register and the low bits
> (from EA) in the odd register.

But that doesn't match a test I just did on godbolt.
If the order is backwards then you do need to swap low and high
and only use 'full' (aka full_partially_be) for the asm constraint.

David

> 
> I suspect (as in the other email I just sent) that when you do:
> 	u128 x;
> 
> 	asm(... : "=r" (x))
> you are getting the register that holds the low bits of 'x'.
> But you want the one containing the high bits so that you can use L[]
> to reference the low bits.
> The code might appear to work because on a function call the lower
> register contains the low bits; so, if the register isn't reused,
> L[x] will be the high bits.
> 
> You might be able to tell which registers gcc thinks are 'live'
> by adding one to the clobber list.
> You can't add one that is in use; so it should force an alternative
> register allocation.
> 
> David
> 
> 
>  


