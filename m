Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B6B2606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 22:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdsUGPcs
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfFhM2kBDz3fR1;
	Wed, 02 Dec 2026 09:20:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::334"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796163635;
	cv=none; b=nS+SbQ77TXQo0rr+X5ACAwueAxR05D2vdGnQuNvnY3ogAqHetVEE02HXwGOMfz7hOQ8o1pHDsHStoW83mCBKlKCnia9hOl7HDnoGQ+uJdNMXfCso/90zSKgxD/JdoheTcURu1KYngTugSDZ99ZLSFiDPHoswSXW3BAOaJZQ8mYsDiu3ImgEY1IiiLlI/ETydaR0DRRVcV1cfdJ0Q2FzklPZ26a85L+bWWDG0e2IkYZYdgZV9Twy0VMOWYK0Bn/FEG+RNSsZjqNaYbVatYnsPP2jcPjDns0Phn/F2mVDKF/39VNGdHOhI8WM2/A1f7W8EbAEMRJB4Px59l3uqZI0bgw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796163635; c=relaxed/relaxed;
	bh=9f0FGRklgS+w051l5RwetNuRSzHyXgPGAaMPGVl5TOQ=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=KZsbzpkVBzzFC0Hu8HrrvH3rM0bl63Zs+S6uOA+V+WVY7hSgAfTJ8FbNMmvBR0Zy+iRIveiEBgUfThrbwGcxSiY10fQ/BWB1tAk1oOiawxOacJYNW95B9VAjmJhwYcbtG0RymJQpYUz3z7z8cD1YvyNd3GW3ro+Hbxv5Mteti8RqhhWKdkpeqEKJpInPExinQvwGTG+DXPuwfAQSPtHdYqaY1iP9sIopcuda8t0pgxQE/PBP9971DKiALhJILy7wFZfDyVnub6xOXIZW25AUgMEaYXPoxp9WAWlKe5iLiF//BjuasZykzT+cuBI47lAhUQVekpu107S1yOMEGr62hQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdsUGPcs; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdsUGPcs;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com [IPv6:2a00:1450:4864:20::334])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfFhK4MmQz3fR0
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 09:20:32 +1100 (AEDT)
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so127254145e9.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 14:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796163624; x=1796768424; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9f0FGRklgS+w051l5RwetNuRSzHyXgPGAaMPGVl5TOQ=;
        b=OdsUGPcsvFn5wo1p/O30UWm59G3fXjVvo/yhBQHB/AkpQFDn3FutHFa2Ev5En1abTX
         C+WwZ+2tqHxJULkzQ9l+v28VVKp+i+3wAXsDyhK05Vf/nbuPPbHbEXFXtrMRYJpEsz5B
         ymPtp1otneFkFP781XOoUwtkxScWiOFDyF/A/FizSDKdZjvuZUhhmNHOlQ0FaKG7OXW8
         PjtSfk6yvErZszoM5LL1M9tbdXKe0rh255CAlxjGV0kENVqUuex2B6vzzTx22qcSvuf+
         JNdBijW1HANN0gX/qmlU4brfO3L+mSEMYMiXkWHfhWFX5tW9vM2ynjuujK144iNzVBK/
         opYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163624; x=1796768424;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9f0FGRklgS+w051l5RwetNuRSzHyXgPGAaMPGVl5TOQ=;
        b=txmv4wyBDFM1JJ2j6CVzjEjqtpcFvNA7wFOynD5A5D4bsNaAdct+HMMiDZ4HmKA0uJ
         DawcFtzFhY01l8OavqXKhl8hRQUjzOkpV3TVAP4ljs5joNldMuhL3qTL9mL5RwwgA9T7
         QGPlLbTIDbsAeiNylNXDs1Z7TTqnicS+xLbij5eVrgwyuc3kxYAiCNCRjKoU1WLGIOgG
         nn07m/jn9X1HV1PAC08pijSLW/o8qEMwE8xXIpxIsdjgjgHqaX3qFv05+r/I4jCnrU/t
         iDWkb534QfVGsY8k1Tn6M/JAiVQ/2ZeL6FnX9LGn3y3Q1h2v6bQf7YwX0dgAq2bjpL+e
         5hag==
X-Gm-Message-State: APuU4Z8uMzhjFhBm/gxBCmE36w0viwyKFjWOPuIC4ODDytsx5LvNoAsk
	tlyiCRT5EKoQmSUS9JW8QDVfK8qm/s2lQ5+X0Gz1FtT0zRYVljCAPpOV
X-Gm-Gg: AZFdTZfjt3Pt+HYa1Sp6IYlOy9t4QyXwPWz1yxlS3XEHfuLn49iiqQkkzQgpeGikNqG
	0hVldTlaAgmcdpniw4Q96AQ8q+yZlktUjDdTYdLUrTMASLZqR3U5ll2Ay2h4PcoP9IszKuKCdSY
	KpdWel0xspMrUHHpZvN24LuBEMImAgQN/xxMVEd8tptg1+3d49F9rCAvWwjkjPD6kzmupCnZf8R
	ffNjBHlYaNmZc8FJqnLMA5SwwJGDVfgEaojznSCOD88I2xtXnZOXPpWA2wYvtycKNxo9+vIWwST
	dPx1sixNTqEGibkNPqnHos9bKbx/FltUcleEQrrXGf+GDDmY69tnXSuows4taDtIdCgY9Wr61Ub
	7IfwW3xtv2h3wNWDY/bRFFJqcv+ooUqozFNgvZdEumUdCW2rewzEUfg3dk/JACi2bY1gxfs2Nlc
	quw+BGHxJ29xdxlpm/O2F81oQ2PM/7RaRWsn1raLkb9oHwow/3oPMMiu1qzmUV2+6/1/nJW37uc
	USm9Hi5QWEyyu5psOUxVPiteLGPmR03x+PgcBmqiGZ3grXhz6tNk6E3p6ZSaCoR+9pCh5MC/1N4
	PHVIn8y1OWJzZw8giruc0wNb7jufOmo5+hLmKKuHaXKGDJQJcp1eYXRP3CYUeNT5
X-Received: by 2002:a05:600c:1548:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bb88800013mr813935605e9.6.1796163623793;
        Tue, 01 Dec 2026 14:20:23 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm384941995e9.4.2026.12.01.14.20.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:20:23 -0800 (PST)
Date: Tue, 1 Dec 2026 22:20:22 +0000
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
Message-ID: <20261201222022.166b43eb@pumpkin>
In-Reply-To: <20261201170926.39183e2a@pumpkin>
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
	<20261125174035.1412724-2-nysal@linux.ibm.com>
	<20261126112714.021a3e66@pumpkin>
	<aw7LJHdBGG1IOY5S@li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com>
	<20261201144804.6a0270d5@pumpkin>
	<20261201145831.7d897df2@pumpkin>
	<20261201170926.39183e2a@pumpkin>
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

On Tue, 1 Dec 2026 17:09:26 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> On Tue, 1 Dec 2026 14:58:31 +0000
> David Laight <david.laight.linux@gmail.com> wrote:
> 
> > On Tue, 1 Dec 2026 14:48:04 +0000
> > David Laight <david.laight.linux@gmail.com> wrote:
> >   
> > > On Tue, 1 Dec 2026 19:22:06 +0530
> > > "Nysal Jan K.A." <nysal@linux.ibm.com> wrote:
> > >     
> > > > On Thu, Nov 26, 2026 at 11:27:14AM +0000, David Laight wrote:      
> > > > > On Wed, 25 Nov 2026 23:10:22 +0530
> > > > > "Nysal Jan K.A." <nysal@linux.ibm.com> wrote:
> > > > >         
> > > > > >  
> > > > > > +#ifdef CONFIG_HAVE_CMPXCHG_DOUBLE
> > > > > > +union __u128_halves {
> > > > > > +	u128 full __mode(PTI);
> > > > > > +	struct {
> > > > > > +		u64 low, high;        
> > > > > 
> > > > > There seems to be a mismatch between the register order that PTI
> > > > > assigns and the one that C uses.
> > > > > It might be less confusing to swap low and high in the above
> > > > > and only use 'full' (probably renamed) in the asm statement.
> > > > >         
> > > > 
> > > > I can swap high and low here to indicate that it maps to the big-endian
> > > > register layout if that makes it less confusing.      
> > > 
> > > But AFICT it doesn't (if I believe the AI from google for "ppc64le lq word order".
> > > The high bits (from EA + 8) end up in the even register and the low bits
> > > (from EA) in the odd register.    
> > 
> > But that doesn't match a test I just did on godbolt.
> > If the order is backwards then you do need to swap low and high
> > and only use 'full' (aka full_partially_be) for the asm constraint.  
> 
> I'm getting more confused. I don't have a cpu to test this on either.
> The above AI says you can do (reg + reg), but godbolt's gcc 16.2.0
> will only assemble (reg + const*16).
> See https://www.godbolt.org/z/KParbvPa7
> (and fiddle with what is assigned to [v])
> 
> I also found this comment in a patch to qemu:
> +    /* Note that the low part is always in RD+1, even in LE mode.  */
> +    lo = cpu_gpr[rd + 1];
> +    hi = cpu_gpr[rd];
> 
> So it might be that gcc is actually getting it wrong.
> Needs testing on a physical cpu.

Answering myself again...
It might 'just' be that the resister pair assignments that gcc uses
for __int128 are the opposite way around the those the cpu uses for
lq/stq instructions.
That means that you can't use lq/stq to read/write an __int128
from memory.
The asm code is all consistent L[x] accesses 'reg+1' to get the low
64 bits (ie the LE mode the cpu is inverting A3 as well as inverting
the lower address bits).
So I think you need something like:
	/* gcc assigns the registers in the opposite order to the hardware */
	union reg_pair {
		u128 reg_pair __mode(PTI);
		struct { u64 high, low; };
	};
and then only access high/low from C and reg_pair from the asm constraint.
(It might need a bigger comment...)

David

> 
> David
> 
> > 
> > David
> >   
> > > 
> > > I suspect (as in the other email I just sent) that when you do:
> > > 	u128 x;
> > > 
> > > 	asm(... : "=r" (x))
> > > you are getting the register that holds the low bits of 'x'.
> > > But you want the one containing the high bits so that you can use L[]
> > > to reference the low bits.
> > > The code might appear to work because on a function call the lower
> > > register contains the low bits; so, if the register isn't reused,
> > > L[x] will be the high bits.
> > > 
> > > You might be able to tell which registers gcc thinks are 'live'
> > > by adding one to the clobber list.
> > > You can't add one that is in use; so it should force an alternative
> > > register allocation.
> > > 
> > > David
> > > 
> > > 
> > >      
> >   
> 


